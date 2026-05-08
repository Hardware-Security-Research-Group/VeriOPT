`timescale 1ns/1ps

module traffic_light (
    input wire rst_n,       // Reset signal (active low)
    input wire clk,         // Clock signal
    input wire pass_request,// Request signal for allowing vehicles to pass
    output reg [7:0] clock, // An 8-bit output representing the count value of the internal counter
    output reg red,         // Output signal representing the red state of the traffic lights
    output reg yellow,      // Output signal representing the yellow state of the traffic lights
    output reg green        // Output signal representing the green state of the traffic lights
);

// Declare state parameters
parameter idle = 2'd0;
parameter s1_red = 2'd1;
parameter s2_yellow = 2'd2;
parameter s3_green = 2'd3;

// Declare internal registers
reg [7:0] cnt;             // Internal counter for timing purposes
reg [1:0] state;           // Current state of the traffic light controller
reg p_red, p_yellow, p_green; // Next values for the red, yellow, and green signals

// Step 3: State Transition Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset condition
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;
    end else begin
        case (state)
            // State: idle
            idle: begin
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                state <= s1_red; // Transition to s1_red
            end

            // State: s1_red
            s1_red: begin
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                if (cnt == 3)
                    state <= s3_green; // Transition to s3_green
                else
                    state <= s1_red;   // Remain in s1_red
            end

            // State: s2_yellow
            s2_yellow: begin
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                if (cnt == 3)
                    state <= s1_red;   // Transition to s1_red
                else
                    state <= s2_yellow; // Remain in s2_yellow
            end

            // State: s3_green
            s3_green: begin
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                if (cnt == 3)
                    state <= s2_yellow; // Transition to s2_yellow
                else
                    state <= s3_green;  // Remain in s3_green
            end
        endcase
    end
end

// Step 4: Counter Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        cnt <= 8'd10; // Reset counter to 10
    else if (pass_request && green && (cnt > 10))
        cnt <= 8'd10; // Shorten green time to 10 if pass_request is active
    else if (!green && p_green)
        cnt <= 8'd60; // Set counter to 60 when transitioning from green
    else if (!yellow && p_yellow)
        cnt <= 8'd5;  // Set counter to 5 when transitioning from yellow
    else if (!red && p_red)
        cnt <= 8'd10; // Set counter to 10 when transitioning from red
    else
        cnt <= cnt - 1; // Normal decrement
end

// Step 5: Assign statement
assign clock = cnt;

// Step 6: Output Signal Logic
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