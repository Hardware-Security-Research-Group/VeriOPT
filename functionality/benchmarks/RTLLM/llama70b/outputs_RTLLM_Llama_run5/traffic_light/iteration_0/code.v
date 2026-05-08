module traffic_light(
    input clk,
    input rst_n,
    input pass_request,
    output wire [7:0] clock,
    output reg red,
    output reg yellow,
    output reg green
);

// Step 1: Declare parameters
parameter idle = 2'd0, s1_red = 2'd1, s2_yellow = 2'd2, s3_green = 2'd3;

// Step 2: Declare registers and wires
reg [7:0] cnt; // internal counter
reg [1:0] state; // current state of the traffic light controller
reg p_red, p_yellow, p_green; // next values for the red, yellow, and green signals

// Step 3: Implement state transition logic
always @(posedge clk or negedge rst_n) begin
    // State transition logic
    if (!rst_n) begin
        // Reset state to idle and set all signals to 0
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;
    end else begin
        // Handle each state
        case (state)
            idle: begin
                // Transition to s1_red state immediately
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                state <= s1_red;
            end
            s1_red: begin
                // Set red signal to 1 and wait for a count of 3
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                if (cnt == 3) begin
                    // Transition to s3_green state
                    state <= s3_green;
                end else begin
                    // Remain in s1_red state
                    state <= s1_red;
                end
            end
            s2_yellow: begin
                // Set yellow signal to 1 and wait for a count of 3
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                if (cnt == 3) begin
                    // Transition to s1_red state
                    state <= s1_red;
                end else begin
                    // Remain in s2_yellow state
                    state <= s2_yellow;
                end
            end
            s3_green: begin
                // Set green signal to 1 and wait for a count of 3
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                if (cnt == 3) begin
                    // Transition to s2_yellow state
                    state <= s2_yellow;
                end else begin
                    // Remain in s3_green state
                    state <= s3_green;
                end
            end
        endcase
    end
end

// Step 4: Implement counting logic
always @(posedge clk or negedge rst_n) begin
    // Counting logic
    if (!rst_n) begin
        // Reset counter to 10
        cnt <= 10;
    end else if (pass_request && green && (cnt > 10)) begin
        // Set counter to 10 if pass_request is active and green is active
        cnt <= 10;
    end else if (!green && p_green) begin
        // Set counter to 60 if green is inactive and previous green signal was active
        cnt <= 60;
    end else if (!yellow && p_yellow) begin
        // Set counter to 5 if yellow is inactive and previous yellow signal was active
        cnt <= 5;
    end else if (!red && p_red) begin
        // Set counter to 10 if red is inactive and previous red signal was active
        cnt <= 10;
    end else begin
        // Decrement counter normally
        cnt <= cnt - 1;
    end
end

// Step 5: Assign output clock
assign clock = cnt;

// Step 6: Implement output signal logic
always @(posedge clk or negedge rst_n) begin
    // Output signal logic
    if (!rst_n) begin
        // Reset output signals to 0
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