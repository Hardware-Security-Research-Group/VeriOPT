`timescale 1ns/1ns

// Module: traffic_light
module traffic_light (
    input wire rst_n,           // Reset signal (active low)
    input wire clk,             // Clock signal
    input wire pass_request,    // Request signal for allowing vehicles to pass
    output wire [7:0] clock,    // An 8-bit output representing the count value of the internal counter
    output reg red,             // Output signal representing the red state
    output reg yellow,          // Output signal representing the yellow state
    output reg green            // Output signal representing the green state
);

// Step 2: Declare state parameters
parameter idle = 2'd0,
          s1_red = 2'd1,
          s2_yellow = 2'd2,
          s3_green = 2'd3;

// Step 2: Declare registers for state and signals
reg [7:0] cnt;                 // Internal counter for timing
reg [1:0] state;               // Current state of the traffic light controller
reg p_red, p_yellow, p_green;  // Next values for the red, yellow, and green signals

// Step 3: State transition logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset condition
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;			
    end else begin
        case (state)
            idle: begin
                // Transition to s1_red state
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                state <= s1_red;
            end
            s1_red: begin
                // Set red signal and wait for count
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                if (cnt == 3) 
                    state <= s3_green;
                else
                    state <= s1_red;
            end
            s2_yellow: begin
                // Set yellow signal and wait for count
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                if (cnt == 3) 
                    state <= s1_red;
                else
                    state <= s2_yellow;
            end
            s3_green: begin
                // Set green signal and wait for count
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

// Step 4: Counter logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        cnt <= 8'd10;
    else if (pass_request && green && (cnt > 10))
        cnt <= 8'd10;
    else if (!green && p_green)
        cnt <= 8'd60;
    else if (!yellow && p_yellow)
        cnt <= 8'd5;
    else if (!red && p_red)
        cnt <= 8'd10;	
    else 
        cnt <= cnt - 1;
end

// Step 5: Assign internal counter to output clock
assign clock = cnt;

// Step 6: Output signal logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        yellow <= 1'b0;
        red <= 1'b0;
        green <= 1'b0;
    end else begin
        yellow <= p_yellow;
        red <= p_red;
        green <= p_green;
    end
end

endmodule