`timescale 1ns/1ns

module traffic_light (
    input wire clk,
    input wire rst_n,
    input wire pass_request,
    output wire [7:0] clock,
    output reg red,
    output reg yellow,
    output reg green
);

// Parameters for state encoding
parameter idle = 2'd0, s1_red = 2'd1, s2_yellow = 2'd2, s3_green = 2'd3;

// Registers to hold the state and counter
reg [7:0] cnt;
reg [1:0] state;
reg p_red, p_yellow, p_green;	

// Step 1: State Transition Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset condition: initialize state and output signals
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;			
    end else begin
        case (state)
            idle: begin
                // Transition from idle to s1_red
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                state <= s1_red;
            end
            s1_red: begin
                // Set red signal, check counter to transition to s3_green
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                if (cnt == 3)
                    state <= s3_green;
                else
                    state <= s1_red;
            end
            s2_yellow: begin
                // Set yellow signal, check counter to transition to s1_red
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                if (cnt == 3)
                    state <= s1_red;
                else
                    state <= s2_yellow;
            end
            s3_green: begin
                // Set green signal, check counter to transition to s2_yellow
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

// Step 2: Counter Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the counter
        cnt <= 8'd10;
    end else begin
        // Adjust the counter based on conditions
        if (pass_request && p_green && (cnt > 10)) begin
            cnt <= 8'd10;
        end else if (!p_green && (state == s3_green)) begin
            cnt <= 8'd60;
        end else if (!p_yellow && (state == s2_yellow)) begin
            cnt <= 8'd5;
        end else if (!p_red && (state == s1_red)) begin
            cnt <= 8'd10;
        end else begin
            cnt <= cnt - 1;
        end
    end
end

// Step 3: Assign Counter to Output
assign clock = cnt;

// Step 4: Output Signal Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the output signals
        red <= 1'b0;
        yellow <= 1'b0;
        green <= 1'b0;
    end else begin
        // Update output signals based on previous states
        red <= p_red;
        yellow <= p_yellow;
        green <= p_green;
    end
end

endmodule