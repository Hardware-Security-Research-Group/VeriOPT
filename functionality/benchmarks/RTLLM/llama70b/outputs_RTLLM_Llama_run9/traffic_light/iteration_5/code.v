// Step 1: Define the module and parameters
module traffic_light(
    input rst_n, 
    input clk, 
    input pass_request,
    output wire[7:0] clock,
    output reg red,
    output reg yellow,
    output reg green
);

// Define parameters for the states
parameter idle = 2'd0;
parameter s1_red = 2'd1;
parameter s2_yellow = 2'd2;
parameter s3_green = 2'd3;

// Step 2: Declare registers and wires
reg [7:0] cnt; // 8-bit register for the internal counter
reg [1:0] state; // 2-bit register for the current state of the traffic light controller
reg p_red, p_yellow, p_green; // 1-bit registers for the next values of the red, yellow, and green signals

// Step 3: Implement state transition logic
always @(posedge clk or negedge rst_n) begin
    // Reset condition
    if (!rst_n) begin
        // Step 3a: Set the state to idle and reset the next values of the signals
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;
    end else begin
        // Step 3b: Handle different states using a case statement
        case (state)
            idle: begin
                // Step 3c: Transition to s1_red state immediately
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                state <= s1_red;
            end
            s1_red: begin
                // Step 3d: Set the red signal to 1 and wait for a count of 10
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                if (cnt == 10) begin
                    // Step 3e: Transition to s3_green state
                    state <= s3_green;
                end else begin
                    // Step 3f: Remain in s1_red state
                    state <= s1_red;
                end
            end
            s2_yellow: begin
                // Step 3g: Set the yellow signal to 1 and wait for a count of 5
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                if (cnt == 5) begin
                    // Step 3h: Transition to s1_red state
                    state <= s1_red;
                end else begin
                    // Step 3i: Remain in s2_yellow state
                    state <= s2_yellow;
                end
            end
            s3_green: begin
                // Step 3j: Set the green signal to 1 and wait for a count of 60
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                if (cnt == 60) begin
                    // Step 3k: Transition to s2_yellow state
                    state <= s2_yellow;
                end else if (pass_request && (cnt > 10)) begin
                    // Fix: Set cnt to 10 and remain in s3_green state
                    cnt <= 10;
                    state <= s3_green;
                end else begin
                    // Step 3l: Remain in s3_green state
                    state <= s3_green;
                end
            end
        endcase
    end
end

// Step 4: Implement counting logic
always @(posedge clk or negedge rst_n) begin
    // Reset condition
    if (!rst_n) begin
        // Step 4a: Set the counter to 10
        cnt <= 10;
    end else if (state == s1_red && cnt == 10) begin
        // Fix: Reset counter to 60 when transitioning to s3_green
        cnt <= 60;
    end else if (pass_request && green && (cnt > 10)) begin
        // Step 4b: Set the counter to 10 if the pass request is active and the green signal is active
        cnt <= 10;
    end else if (state == s3_green && cnt == 60) begin
        // Fix: Reset counter to 0 when transitioning to s2_yellow
        cnt <= 0;
    end else if (!green && p_green) begin
        // Step 4c: Set the counter to 60 if the green signal is inactive and the previous green signal was active
        cnt <= 60;
    end else if (!yellow && p_yellow) begin
        // Step 4d: Set the counter to 5 if the yellow signal is inactive and the previous yellow signal was active
        cnt <= 5;
    end else if (!red && p_red) begin
        // Step 4e: Set the counter to 10 if the red signal is inactive and the previous red signal was active
        cnt <= 10;
    end else begin
        // Fix: Decrement the counter by 1 in all other cases
        if (cnt > 0) begin
            cnt <= cnt - 1;
        end else begin
            case (state)
                s1_red: cnt <= 10;
                s2_yellow: cnt <= 5;
                s3_green: cnt <= 60;
            endcase
        end
    end
end

// Step 5: Assign output signals
always @(posedge clk or negedge rst_n) begin
    // Reset condition
    if (!rst_n) begin
        // Step 5a: Reset the output signals
        red <= 1'b0;
        yellow <= 1'b0;
        green <= 1'b0;
    end else begin
        // Step 5b: Assign the previous values to the output signals
        red <= p_red;
        yellow <= p_yellow;
        green <= p_green;
    end
end

// Step 6: Assign clock output
assign clock = cnt; // Assign the value of the internal counter to the output clock

endmodule