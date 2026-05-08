module traffic_light(
    input rst_n, 
    input clk, 
    input pass_request,
    output wire[7:0] clock,
    output reg red,
    output reg yellow,
    output reg green
);

// Step 1: Declare parameters
parameter idle = 2'd0, s1_red = 2'd1, s2_yellow = 2'd2, s3_green = 2'd3;

// Step 2: Declare registers and wires
reg [7:0] cnt; // Internal counter
reg [1:0] state; // Current state of the traffic light controller
reg p_red, p_yellow, p_green; // Next values for the red, yellow, and green signals

// Step 3: Implement state transition logic
always @(posedge clk or negedge rst_n) begin
    // Implement state transition logic
    if (!rst_n) begin
        // Reset condition: Set state to idle and signals to 0
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;
    end else begin
        // Handle different states
        case (state)
            idle: begin
                // Step 3a: Idle state - Transition to s1_red state
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                state <= s1_red;
            end
            s1_red: begin
                // Step 3b: s1_red state - Set red signal to 1 and wait for count of 10
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                if (cnt == 10) 
                    state <= s3_green;
                else
                    state <= s1_red;
            end
            s2_yellow: begin
                // Step 3c: s2_yellow state - Set yellow signal to 1 and wait for count of 5
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                if (cnt == 5) 
                    state <= s1_red;
                else
                    state <= s2_yellow;
            end
            s3_green: begin
                // Step 3d: s3_green state - Set green signal to 1 and wait for count of 60
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                // Fix 1: Shorten green time to 10 clocks when pass_request is asserted
                if (pass_request) begin
                    if (cnt > 10) begin
                        cnt <= 10;
                    end
                    if (cnt == 0) 
                        state <= s2_yellow;
                    else
                        state <= s3_green;
                end else begin
                    if (cnt == 60) 
                        state <= s2_yellow;
                    else
                        state <= s3_green;
                end
            end
        endcase
    end
end

// Step 4: Implement counting logic
always @(posedge clk or negedge rst_n) begin
    // Implement counting logic
    if (!rst_n)
        cnt <= 8'd10; // Reset condition: Set counter to 10
    else if (state == s1_red && cnt == 0)
        // Fix 2: Set counter to 10 in s1_red state
        cnt <= 8'd10; 
    else if (state == s3_green && cnt == 0 &&!pass_request)
        // Fix 3: Set counter to 60 in s3_green state when pass_request is not asserted
        cnt <= 8'd60; 
    else if (state == s3_green && cnt == 0 && pass_request)
        // Fix 4: Set counter to 10 when pass_request is asserted
        cnt <= 8'd10; 
    else if (state == s2_yellow && cnt == 0)
        // Fix 5: Set counter to 5 in s2_yellow state
        cnt <= 8'd5; 
    else if (state == s3_green && pass_request)
        // Fix 6: Decrement counter when pass_request is asserted and state is s3_green
        cnt <= cnt - 1; 
    else if (state == s3_green &&!pass_request)
        // Fix 7: Decrement counter normally in s3_green state
        cnt <= cnt - 1; 
    else
        // Fix 8: Do not decrement counter in other states
        cnt <= cnt; 
end

// Step 5: Assign counter value to output
assign clock = cnt;

// Step 6: Handle output signals
always @(posedge clk or negedge rst_n) begin
    // Handle output signals
    if (!rst_n) begin
        // Reset condition: Set signals to 0
        yellow <= 1'd0;
        red <= 1'd0;
        green <= 1'd0;
    end else begin
        // Assign previous values to output signals
        yellow <= p_yellow;
        red <= p_red;
        green <= p_green;
    end
end

endmodule