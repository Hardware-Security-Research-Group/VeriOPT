module traffic_light(
    input clk,
    input rst_n,
    input pass_request,
    output reg [7:0] clock,
    output reg red,
    output reg yellow,
    output reg green
);

// Step 1: Define parameters for the traffic light states
parameter idle = 2'd0;
parameter s1_red = 2'd1;
parameter s2_yellow = 2'd2;
parameter s3_green = 2'd3;

// Step 3: Declare registers for the internal counter, state, and output signals
reg [7:0] cnt;  // Internal counter
reg [1:0] state;  // Current state of the traffic light
reg p_red, p_yellow, p_green;  // Previous values for the output signals

// Step 4: Implement the state transition logic in the first always block
always @(posedge clk or negedge rst_n) begin
    // State transition logic
    if (!rst_n) begin
        // Step 4a: Reset the state and output signals on reset
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;
    end else begin
        case (state)
            idle: begin
                // Step 4b: Transition to s1_red state immediately
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                state <= s1_red;
            end
            s1_red: begin
                // Step 4c: Set the red signal to 1 and wait for a count of 3
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                if (cnt == 3) begin
                    // Step 4d: Transition to s3_green state after counting 3
                    state <= s3_green;
                end else begin
                    // Step 4e: Remain in s1_red state if count is not 3
                    state <= s1_red;
                end
            end
            s2_yellow: begin
                // Step 4f: Set the yellow signal to 1 and wait for a count of 3
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                if (cnt == 3) begin
                    // Step 4g: Transition to s1_red state after counting 3
                    state <= s1_red;
                end else begin
                    // Step 4h: Remain in s2_yellow state if count is not 3
                    state <= s2_yellow;
                end
            end
            s3_green: begin
                // Step 4i: Set the green signal to 1 and wait for a count of 3
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                if (cnt == 3) begin
                    // Step 4j: Transition to s2_yellow state after counting 3
                    state <= s2_yellow;
                end else begin
                    // Step 4k: Remain in s3_green state if count is not 3
                    state <= s3_green;
                end
            end
        endcase
    end
end

// Step 5: Implement the counting logic of the internal counter
always @(posedge clk or negedge rst_n) begin
    // Counting logic
    if (!rst_n) begin
        // Step 5a: Reset the counter on reset
        cnt <= 8'd10;
    end else if (pass_request && green) begin
        // Step 5b: Set the counter to 10 if pass_request is active and green signal is active
        cnt <= 8'd10;
    end else if (!green && p_green) begin
        // Step 5c: Set the counter to 60 if green signal is inactive and previous green signal was active
        cnt <= 8'd60;
    end else if (!yellow && p_yellow) begin
        // Step 5d: Set the counter to 5 if yellow signal is inactive and previous yellow signal was active
        cnt <= 8'd5;
    end else if (!red && p_red) begin
        // Step 5e: Set the counter to 10 if red signal is inactive and previous red signal was active
        cnt <= 8'd10;
    end else begin
        // Step 5f: Decrement the counter normally
        cnt <= cnt - 1;
    end
end

// Step 6: Assign the value of the internal counter to the output clock
assign clock = cnt;

// Step 7: Implement the output signal logic
always @(posedge clk or negedge rst_n) begin
    // Output signal logic
    if (!rst_n) begin
        // Step 7a: Reset the output signals on reset
        red <= 1'b0;
        yellow <= 1'b0;
        green <= 1'b0;
    end else begin
        // Step 7b: Assign the previous values to the output signals
        red <= p_red;
        yellow <= p_yellow;
        green <= p_green;
    end
end

endmodule