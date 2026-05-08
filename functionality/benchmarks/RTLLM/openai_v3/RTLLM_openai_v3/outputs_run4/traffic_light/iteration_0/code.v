`timescale 1ns/1ns

module traffic_light(
    input rst_n,       // Reset signal (active low)
    input clk,         // Clock signal
    input pass_request,// Request signal for allowing vehicles to pass
    output wire [7:0] clock, // An 8-bit output representing the count value of the internal counter
    output reg red,    // Output signal representing the red state of the traffic light
    output reg yellow, // Output signal representing the yellow state of the traffic light
    output reg green   // Output signal representing the green state of the traffic light
);

// Step1: Define parameters for state enumeration
parameter idle = 2'd0, s1_red = 2'd1, s2_yellow = 2'd2, s3_green = 2'd3;

// Step2: Declare registers and wires
reg [7:0] cnt;   // Internal 8-bit counter
reg [1:0] state; // 2-bit register for the current state
reg p_red, p_yellow, p_green; // 1-bit registers for next values of red, yellow, green signals

// Step3: State transition logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step3a: Reset state to idle and all signals to 0
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;
    end else begin
        case (state)
            idle: begin
                // Step3b: Transition from idle to s1_red
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                state <= s1_red;
            end
            s1_red: begin
                // Step3c: Red state logic
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                if (cnt == 3)
                    state <= s3_green;
                else
                    state <= s1_red;
            end
            s2_yellow: begin
                // Step3d: Yellow state logic
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                if (cnt == 3)
                    state <= s1_red;
                else
                    state <= s2_yellow;
            end
            s3_green: begin
                // Step3e: Green state logic
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                if (cnt == 3)
                    state <= s2_yellow;
                else
                    state <= s3_green;
            end
        endcase
    end
end

// Step4: Counter logic
always @(posedge clk or negedge rst_n) begin
    // Step4a: Reset counter logic
    if (!rst_n) begin
        cnt <= 8'd10;
    end else if (pass_request && green && (cnt > 10)) begin
        cnt <= 8'd10;
    end else if (!green && p_green) begin
        cnt <= 8'd60;
    end else if (!yellow && p_yellow) begin
        cnt <= 8'd5;
    end else if (!red && p_red) begin
        cnt <= 8'd10;
    end else begin
        cnt <= cnt - 1;
    end
end

// Step5: Assign counter value to clock output
assign clock = cnt;

// Step6: Output signal logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        red <= 1'b0;
        yellow <= 1'b0;
        green <= 1'b0;
    end else begin
        red <= p_red;
        yellow <= p_yellow;
        green <= p_green;
    end
end

endmodule