module traffic_light(
    input rst_n, 
    input clk, 
    input pass_request,
    output wire[7:0] clock,
    output reg red,
    output reg yellow,
    output reg green
);

// Define the parameters and registers
parameter idle = 2'd0, s1_red = 2'd1, s2_green = 2'd2, s3_yellow = 2'd3;
reg [7:0] cnt;
reg [1:0] state;
reg p_red, p_yellow, p_green;

// Implement the state transition logic
always @(posedge clk or negedge rst_n) begin
    // Reset the state and output signals
    if (!rst_n) begin
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;
    end else begin
        // Use a case statement to handle different states
        case (state)
            idle: begin
                // Set the output signals to 0
                p_red <= 1'b1;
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
                // Wait for a count of 10 before transitioning to s2_green state
                if (cnt == 0) begin
                    // Fix: Transition to s2_green state after 10 clock cycles
                    state <= s2_green;
                end else begin
                    state <= s1_red;
                end
            end
            s2_green: begin
                // Set the green signal to 1
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                // Wait for a count of 60 before transitioning to s3_yellow state
                // OR transition to s3_yellow state if pass_request is active and cnt > 10
                if (cnt == 0 || (pass_request && cnt > 10)) begin
                    // Fix: Transition to s3_yellow state after 60 clock cycles or if pass_request is active and cnt > 10
                    state <= s3_yellow;
                end else begin
                    state <= s2_green;
                end
            end
            s3_yellow: begin
                // Set the yellow signal to 1
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                // Wait for a count of 5 before transitioning to s1_red state
                if (cnt == 0) begin
                    // Fix: Transition to s1_red state after 5 clock cycles
                    state <= s1_red;
                end else begin
                    state <= s3_yellow;
                end
            end
        endcase
    end
end

// Implement the counting logic
always @(posedge clk or negedge rst_n) begin
    // Reset the counter to 10
    if (!rst_n) begin
        cnt <= 8'd10;
    end else if (state == s1_red) begin
        // Set the counter to 10 for s1_red state
        if (cnt == 0) begin
            // Fix: Initialize the counter to 10 when transitioning to s1_red state
            cnt <= 8'd10;
        end else begin
            // Fix: Decrement the counter by 1 in each clock cycle
            cnt <= cnt - 1;
        end
    end else if (state == s2_green) begin
        // Set the counter to 60 for s2_green state
        if (cnt == 0) begin
            // Fix: Initialize the counter to 60 when transitioning to s2_green state
            cnt <= 8'd60;
        end else if (pass_request && cnt > 10) begin
            // Fix: Set the counter to 10 if pass_request is active and cnt > 10
            cnt <= 8'd10;
        end else begin
            // Fix: Decrement the counter by 1 in each clock cycle
            cnt <= cnt - 1;
        end
    end else if (state == s3_yellow) begin
        // Set the counter to 5 for s3_yellow state
        if (cnt == 0) begin
            // Fix: Initialize the counter to 5 when transitioning to s3_yellow state
            cnt <= 8'd5;
        end else begin
            // Fix: Decrement the counter by 1 in each clock cycle
            cnt <= cnt - 1;
        end
    end
end

// Assign the output signals
always @(posedge clk or negedge rst_n) begin
    // Assign the previous values to the output signals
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

// Assign the output clock
assign clock = cnt;

endmodule