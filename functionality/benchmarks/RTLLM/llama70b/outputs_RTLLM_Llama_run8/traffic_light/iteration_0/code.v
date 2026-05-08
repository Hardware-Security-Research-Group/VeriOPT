`timescale 1ns/1ns

module traffic_light(
    input rst_n, 
    input clk, 
    input pass_request,
    output wire[7:0] clock,
    output reg red,
    output reg yellow,
    output reg green
);

parameter idle = 2'd0;
parameter s1_red = 2'd1;
parameter s2_yellow = 2'd2;
parameter s3_green = 2'd3;

// Step1: Declare registers and wires
reg [7:0] cnt; // 8-bit register for internal counter
reg [1:0] state; // 2-bit register for current state
reg p_red, p_yellow, p_green; // 1-bit registers for next values of red, yellow, and green signals

// Step2: State transition logic
always @(posedge clk or negedge rst_n) begin
    // Step2a: Reset condition
    if (!rst_n) begin
        // Step2a1: Reset state, p_red, p_green, and p_yellow to initial values
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;
    end
    else begin
        // Step2b: Handle different states
        case (state)
            idle: begin
                // Step2b1: Transition to s1_red state
                // Step2b1a: Set p_red, p_green, and p_yellow to values for s1_red state
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                // Step2b1b: Transition to s1_red state
                state <= s1_red;
            end
            s1_red: begin
                // Step2b2: Set red signal to 1 and wait for count of 10
                // Step2b2a: Set p_red, p_green, and p_yellow to values for s1_red state
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                // Step2b2b: Check if count is 10
                if (cnt == 10) begin
                    // Step2b2c: Transition to s3_green state
                    state <= s3_green;
                end
                else begin
                    // Step2b2d: Remain in s1_red state
                    state <= s1_red;
                end
            end
            s2_yellow: begin
                // Step2b3: Set yellow signal to 1 and wait for count of 5
                // Step2b3a: Set p_red, p_green, and p_yellow to values for s2_yellow state
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                // Step2b3b: Check if count is 5
                if (cnt == 5) begin
                    // Step2b3c: Transition to s1_red state
                    state <= s1_red;
                end
                else begin
                    // Step2b3d: Remain in s2_yellow state
                    state <= s2_yellow;
                end
            end
            s3_green: begin
                // Step2b4: Set green signal to 1 and wait for count of 60 or shortened count
                // Step2b4a: Set p_red, p_green, and p_yellow to values for s3_green state
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                // Step2b4b: Check if count is 60 or shortened count
                if (cnt == 60 || (pass_request && (cnt > 10))) begin
                    // Step2b4c: Transition to s2_yellow state
                    state <= s2_yellow;
                end
                else begin
                    // Step2b4d: Remain in s3_green state
                    state <= s3_green;
                end
            end
        endcase
    end
end

// Step3: Counting logic for internal counter (cnt)
always @(posedge clk or negedge rst_n) begin
    // Step3a: Reset condition
    if (!rst_n) begin
        // Step3a1: Reset cnt to initial value
        cnt <= 10;
    end
    else begin
        // Step3b: Adjust counter values based on conditions
        if (pass_request && green && (cnt > 10)) begin
            // Step3b1: Shorten green time to 10 clocks
            cnt <= 10;
        end
        else if (!green && p_green) begin
            // Step3b2: Set cnt to 60 for s3_green state
            cnt <= 60;
        end
        else if (!yellow && p_yellow) begin
            // Step3b3: Set cnt to 5 for s2_yellow state
            cnt <= 5;
        end
        else if (!red && p_red) begin
            // Step3b4: Set cnt to 10 for s1_red state
            cnt <= 10;
        end
        else begin
            // Step3b5: Decrement cnt normally
            cnt <= cnt - 1;
        end
    end
end

// Step4: Assign value of internal counter (cnt) to output clock
assign clock = cnt;

// Step5: Handle output signals
always @(posedge clk or negedge rst_n) begin
    // Step5a: Reset condition
    if (!rst_n) begin
        // Step5a1: Reset red, yellow, and green to initial values
        red <= 1'b0;
        yellow <= 1'b0;
        green <= 1'b0;
    end
    else begin
        // Step5b: Assign previous values to output signals
        red <= p_red;
        yellow <= p_yellow;
        green <= p_green;
    end
end

endmodule