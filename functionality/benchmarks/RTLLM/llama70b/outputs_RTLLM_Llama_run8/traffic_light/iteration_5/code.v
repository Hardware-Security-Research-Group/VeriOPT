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
parameter RED_COUNT = 10;
parameter GREEN_COUNT = 60;
parameter YELLOW_COUNT = 5;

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
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                // Step2b1b: Transition to s1_red state
                state <= s1_red;
            end
            s1_red: begin
                // Step2b2: Set red signal to 1 and wait for count of RED_COUNT
                // Step2b2a: Set p_red, p_green, and p_yellow to values for s1_red state
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                // Step2b2b: Check if count is RED_COUNT
                if (cnt == 0) begin
                    // Step2b2c: Transition to s3_green state
                    state <= s3_green;
                    // Fix: Reset cnt to GREEN_COUNT when transitioning to s3_green state
                    cnt <= GREEN_COUNT;
                end
                else begin
                    // Step2b2d: Remain in s1_red state
                    state <= s1_red;
                end
            end
            s2_yellow: begin
                // Step2b3: Set yellow signal to 1 and wait for count of YELLOW_COUNT
                // Step2b3a: Set p_red, p_green, and p_yellow to values for s2_yellow state
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                // Step2b3b: Check if count is YELLOW_COUNT
                if (cnt == 0) begin
                    // Step2b3c: Transition to s1_red state
                    state <= s1_red;
                    // Fix: Reset cnt to RED_COUNT when transitioning to s1_red state
                    cnt <= RED_COUNT;
                end
                else begin
                    // Step2b3d: Remain in s2_yellow state
                    state <= s2_yellow;
                end
            end
            s3_green: begin
                // Step2b4: Set green signal to 1 and wait for count of GREEN_COUNT or shortened count
                // Step2b4a: Set p_red, p_green, and p_yellow to values for s3_green state
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                // Step2b4b: Check if count is GREEN_COUNT or shortened count
                if (cnt == 0) begin
                    // Step2b4c: Transition to s2_yellow state
                    state <= s2_yellow;
                    // Fix: Reset cnt to YELLOW_COUNT when transitioning to s2_yellow state
                    cnt <= YELLOW_COUNT;
                end
                else if (pass_request && (cnt > 10)) begin
                    // Fix: Shorten green time to 10 clocks
                    cnt <= 10;
                    state <= s3_green; // Fix: Remain in s3_green state
                end
                else if (pass_request && (cnt <= 10)) begin
                    // Fix: Transition to s2_yellow state immediately
                    state <= s2_yellow;
                    cnt <= YELLOW_COUNT; // Fix: Reset cnt to YELLOW_COUNT when transitioning to s2_yellow state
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
        cnt <= RED_COUNT;
    end
    else begin
        // Step3b: Decrement cnt
        if (cnt > 0) begin
            if ((state == s3_green) && pass_request && (cnt > 10)) begin
                // Fix: Do not decrement cnt when shortening green time
            end
            else begin
                cnt <= cnt - 1;
            end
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