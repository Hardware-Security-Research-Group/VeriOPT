module traffic_light(
    input rst_n, 
    input clk, 
    input pass_request,
    output wire[7:0] clock,
    output reg red,
    output reg yellow,
    output reg green
);

// Step 2: Define the parameters and registers
parameter idle = 2'd0, s1_red = 2'd1, s2_yellow = 2'd2, s3_green = 2'd3;
reg [7:0] cnt;
reg [1:0] state;
reg p_red, p_yellow, p_green;

// Step 3: Implement the state transition logic
always @(posedge clk or negedge rst_n) begin
    // Step 3: Implement the state transition logic
    if (!rst_n) begin
        // Reset the state and output signals
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;
    end else begin
        // Use a case statement to handle different states
        case (state)
            idle: begin
                // Set the output signals to 0
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                // Transition to s1_red state
                state <= s1_red;
            end
            s1_red: begin
                // Set the red signal to 1
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                // Wait for a count of 3 before transitioning to s3_green state
                if (cnt == 3) begin
                    state <= s3_green;
                end else begin
                    state <= s1_red;
                end
            end
            s2_yellow: begin
                // Set the yellow signal to 1
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                // Wait for a count of 3 before transitioning to s1_red state
                if (cnt == 3) begin
                    state <= s1_red;
                end else begin
                    state <= s2_yellow;
                end
            end
            s3_green: begin
                // Set the green signal to 1
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                // Wait for a count of 3 before transitioning to s2_yellow state
                if (cnt == 3) begin
                    state <= s2_yellow;
                end else begin
                    state <= s3_green;
                end
            end
        endcase
    end
end

// Step 4: Implement the counting logic
always @(posedge clk or negedge rst_n) begin
    // Step 4: Implement the counting logic
    if (!rst_n) begin
        // Reset the counter to 10
        cnt <= 8'd10;
    end else if (pass_request && p_green) begin
        // Set the counter to 10 if pass_request is active and green signal is active
        cnt <= 8'd10;
    end else if (!p_green && p_green) begin
        // Set the counter to 60 if green signal is inactive and previous green signal was active
        cnt <= 8'd60;
    end else if (!p_yellow && p_yellow) begin
        // Set the counter to 5 if yellow signal is inactive and previous yellow signal was active
        cnt <= 8'd5;
    end else if (!p_red && p_red) begin
        // Set the counter to 10 if red signal is inactive and previous red signal was active
        cnt <= 8'd10;
    end else begin
        // Decrement the counter normally
        cnt <= cnt - 1;
    end
end

// Step 6: Assign the output clock
assign clock = cnt;

// Step 5: Assign the output signals
always @(posedge clk or negedge rst_n) begin
    // Step 5: Assign the output signals
    if (!rst_n) begin
        // Reset the output signals to 0
        red <= 1'b0;
        yellow <= 1'b0;
        green <= 1'b0;
    end else begin
        // Assign the previous values to the output signals
        red <= p_red;
        yellow <= p_yellow;
        green <= p_green;
    end
end

endmodule