`timescale 1ns/1ns

module traffic_light (
    input rst_n,            // Reset signal (active low)
    input clk,              // Clock signal
    input pass_request,     // Request signal for allowing vehicles to pass
    output reg [7:0] clock, // 8-bit output representing the count value of the internal counter
    output reg red,         // Output signal for red light
    output reg yellow,      // Output signal for yellow light
    output reg green        // Output signal for green light
);

// Parameters representing different states of the traffic light controller
parameter idle = 2'd0,
          s1_red = 2'd1,
          s2_yellow = 2'd2,
          s3_green = 2'd3;

// Registers for state and counting logic
reg [7:0] cnt;             // Internal counter for timing purposes
reg [1:0] state;           // Current state of the traffic light controller
reg p_red, p_yellow, p_green; // Registers for next values of the signals

// Step 1: State Transition Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;
        cnt <= 8'd10; // Fix: Initialize counter during reset
    end else begin
        case (state)
            idle: begin
                // Initial state
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                state <= s1_red;
                cnt <= 8'd10; // Fix: Initialize counter for red light duration
            end
            s1_red: begin
                // Red light state
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                if (cnt == 0) begin
                    state <= s3_green;
                    cnt <= 8'd60; // Fix: Initialize counter for green light duration
                end
            end
            s2_yellow: begin
                // Yellow light state
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                if (cnt == 0) begin
                    state <= s1_red;
                    cnt <= 8'd10; // Fix: Initialize counter for red light duration
                end
            end
            s3_green: begin
                // Green light state
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                if (pass_request && cnt > 10) begin
                    cnt <= 8'd10; // Fix: Shorten green light duration on pass_request
                end
                if (cnt == 0) begin
                    state <= s2_yellow;
                    cnt <= 8'd5; // Fix: Initialize counter for yellow light duration
                end
            end
        endcase
    end
end

// Step 2: Counter Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        cnt <= 8'd10; // Fix: Ensure counter is reset
    else if (state != idle && cnt > 0)
        cnt <= cnt - 1; // Fix: Decrement counter normally if not idle and greater than zero
end

// Step 3: Assign Statement
assign clock = cnt;

// Step 4: Output Signals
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