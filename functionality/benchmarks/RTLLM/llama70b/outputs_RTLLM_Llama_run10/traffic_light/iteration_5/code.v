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

// Implement the state transition logic and counting logic
always @(posedge clk or negedge rst_n) begin
    // Reset the state and output signals
    if (!rst_n) begin
        state <= s1_red; // Fix: Initialize state to s1_red
        p_red <= 1'b1;
        p_green <= 1'b0;
        p_yellow <= 1'b0;
        cnt <= 8'd10; // Fix: Initialize counter to 10 for s1_red state
    end else begin
        // Use a case statement to handle different states
        case (state)
            s1_red: begin
                // Set the red signal to 1
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                // Decrement the counter by 1 in each clock cycle
                if (cnt == 1) begin
                    // Fix: Transition to s2_green state when counter reaches 0
                    state <= s2_green;
                    cnt <= 8'd60; // Fix: Initialize counter to 60 for s2_green state
                end else begin
                    cnt <= cnt - 1; // Fix: Decrement counter
                end
            end
            s2_green: begin
                // Set the green signal to 1
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                // Decrement the counter by 1 in each clock cycle
                if (cnt == 1) begin
                    // Fix: Transition to s3_yellow state when counter reaches 0
                    if (pass_request) begin
                        state <= s3_yellow;
                        cnt <= 8'd10; // Fix: Initialize counter to 10 for s3_yellow state
                    end else begin
                        state <= s3_yellow;
                        cnt <= 8'd5; // Fix: Initialize counter to 5 for s3_yellow state
                    end
                end else if (pass_request) begin
                    // Fix: Set counter to 10 if pass_request is active
                    cnt <= 8'd10;
                    state <= s3_yellow;
                end else begin
                    cnt <= cnt - 1; // Fix: Decrement counter
                end
            end
            s3_yellow: begin
                // Set the yellow signal to 1
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                // Decrement the counter by 1 in each clock cycle
                if (cnt == 1) begin
                    // Fix: Transition to s1_red state when counter reaches 0
                    state <= s1_red;
                    cnt <= 8'd10; // Fix: Initialize counter to 10 for s1_red state
                end else begin
                    cnt <= cnt - 1; // Fix: Decrement counter
                end
            end
        endcase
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