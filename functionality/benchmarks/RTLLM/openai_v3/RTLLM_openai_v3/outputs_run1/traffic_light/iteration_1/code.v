`timescale 1ns/1ns

module traffic_light (
    input clk,
    input rst_n,
    input pass_request,
    output reg [7:0] clock,
    output reg red,
    output reg yellow,
    output reg green
);

    // Parameter definitions for state encoding
    parameter idle = 2'd0,
              s1_red = 2'd1,
              s2_yellow = 2'd2,
              s3_green = 2'd3;

    // Register declarations
    reg [7:0] cnt; // 8-bit counter for timing
    reg [1:0] state; // 2-bit register for current state
    reg p_red, p_yellow, p_green; // Previous state registers

    // State transition logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition
            state <= idle;
            p_red <= 1'b0;
            p_green <= 1'b0;
            p_yellow <= 1'b0;
        end else begin
            // State transition based on current state
            case (state)
                idle: begin
                    p_red <= 1'b0;
                    p_green <= 1'b0;
                    p_yellow <= 1'b0;
                    state <= s1_red;
                end
                s1_red: begin
                    p_red <= 1'b1;
                    p_green <= 1'b0;
                    p_yellow <= 1'b0;
                    if (cnt == 1) // Fix: Correct transition condition
                        state <= s3_green;
                end
                s2_yellow: begin
                    p_red <= 1'b0;
                    p_green <= 1'b0;
                    p_yellow <= 1'b1;
                    if (cnt == 1) // Fix: Correct transition condition
                        state <= s1_red;
                end
                s3_green: begin
                    p_red <= 1'b0;
                    p_green <= 1'b1;
                    p_yellow <= 1'b0;
                    if (cnt == 1) // Fix: Correct transition condition
                        state <= s2_yellow;
                end
            endcase
        end
    end

    // Counter logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            cnt <= 8'd10; // Fix: Reset counter to 10
        else if (pass_request && p_green && (cnt > 10))
            cnt <= 8'd10; // Fix: Shorten green time to 10 clocks
        else if (state == s3_green && cnt == 1)
            cnt <= 8'd5; // Fix: Set counter for yellow state
        else if (state == s2_yellow && cnt == 1)
            cnt <= 8'd10; // Fix: Set counter for red state
        else if (state == s1_red && cnt == 1)
            cnt <= 8'd60; // Fix: Set counter for green state
        else
            cnt <= cnt - 1; // Normal decrement
    end

    // Assign counter to clock output
    assign clock = cnt;

    // Output signal assignment
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            red <= 1'd0;
            yellow <= 1'd0;
            green <= 1'd0;
        end else begin
            red <= p_red;
            yellow <= p_yellow;
            green <= p_green;
        end
    end

endmodule