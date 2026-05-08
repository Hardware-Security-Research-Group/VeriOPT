`timescale 1ns/1ns

module traffic_light (
    input rst_n, 
    input clk, 
    input pass_request,
    output reg [7:0] clock,
    output reg red,
    output reg yellow,
    output reg green
);

// Step 2: Define state parameters
parameter idle = 2'd0,
          s1_red = 2'd1,
          s2_yellow = 2'd2,
          s3_green = 2'd3;

// Step 3: Declare registers for counter and state
reg [7:0] cnt;
reg [1:0] state;
reg p_red, p_yellow, p_green;

// Step 4: State transition logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset state and signals
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;
    end else begin
        case (state)
            idle: begin
                // Transition from idle to s1_red
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                state <= s1_red;
            end
            s1_red: begin
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                // Wait for 3 cycles before transitioning
                if (cnt == 3) 
                    state <= s3_green;
                else
                    state <= s1_red;
            end
            s2_yellow: begin
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                // Wait for 3 cycles before transitioning
                if (cnt == 3) 
                    state <= s1_red;
                else
                    state <= s2_yellow;
            end
            s3_green: begin
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                // Wait for 3 cycles before transitioning
                if (cnt == 3) 
                    state <= s2_yellow;
                else
                    state <= s3_green;
            end
        endcase
    end
end

// Step 5: Counter logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        cnt <= 8'd10; // Reset counter
    else if (pass_request && green && (cnt > 10))
        cnt <= 8'd10; // Shorten green time if pass_request is active
    else if (!green && p_green)
        cnt <= 8'd60; // Reset counter when transitioning from green
    else if (!yellow && p_yellow)
        cnt <= 8'd5;  // Reset counter when transitioning from yellow
    else if (!red && p_red)
        cnt <= 8'd10; // Reset counter when transitioning from red
    else
        cnt <= cnt - 1; // Decrement counter normally
end

// Step 6: Assign counter to output clock
assign clock = cnt;

// Step 7: Output signal logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset outputs
        yellow <= 1'b0;
        red <= 1'b0;
        green <= 1'b0;
    end else begin
        // Update outputs based on state signals
        yellow <= p_yellow;
        red <= p_red;
        green <= p_green;
    end
end

endmodule