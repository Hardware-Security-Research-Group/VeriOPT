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

    // Step 1: Parameter definitions for state encoding
    parameter idle = 2'd0,
              s1_red = 2'd1,
              s2_yellow = 2'd2,
              s3_green = 2'd3;

    // Step 1: Register declarations
    reg [7:0] cnt; // 8-bit counter for timing
    reg [1:0] state; // 2-bit register for current state
    reg p_red, p_yellow, p_green; // Previous state registers

    // Step 2: State transition logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Step 2a: Reset condition
            state <= idle;
            p_red <= 1'b0;
            p_green <= 1'b0;
            p_yellow <= 1'b0;
        end else begin
            // Step 2: State transition based on current state
            case (state)
                idle: begin
                    // Step 2a: Transition to s1_red from idle
                    p_red <= 1'b0;
                    p_green <= 1'b0;
                    p_yellow <= 1'b0;
                    state <= s1_red;
                end
                s1_red: begin
                    // Step 2b: Handle s1_red state
                    p_red <= 1'b1;
                    p_green <= 1'b0;
                    p_yellow <= 1'b0;
                    if (cnt == 3) 
                        state <= s3_green;
                    else
                        state <= s1_red;
                end
                s2_yellow: begin
                    // Step 2c: Handle s2_yellow state
                    p_red <= 1'b0;
                    p_green <= 1'b0;
                    p_yellow <= 1'b1;
                    if (cnt == 3) 
                        state <= s1_red;
                    else
                        state <= s2_yellow;
                end
                s3_green: begin
                    // Step 2d: Handle s3_green state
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

    // Step 3: Counter logic
    always @(posedge clk or negedge rst_n) begin
        // Step 3a: Reset condition for counter
        if (!rst_n)
            cnt <= 8'd10;
        else if (pass_request && p_green && (cnt > 10))
            // Step 3b: Adjust counter when pass_request is active
            cnt <= 8'd10;
        else if (!p_green && p_green)
            // Step 3c: Reset counter for green
            cnt <= 8'd60;
        else if (!p_yellow && p_yellow)
            // Step 3d: Reset counter for yellow
            cnt <= 8'd5;
        else if (!p_red && p_red)
            // Step 3e: Reset counter for red
            cnt <= 8'd10;
        else
            // Step 3f: Normal decrement
            cnt <= cnt - 1;
    end

    // Step 4: Assign counter to clock output
    assign clock = cnt;

    // Step 4: Output signal assignment
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Step 4a: Reset condition for outputs
            red <= 1'd0;
            yellow <= 1'd0;
            green <= 1'd0;
        end else begin
            // Step 4b: Assign previous state to outputs
            red <= p_red;
            yellow <= p_yellow;
            green <= p_green;
        end
    end

endmodule