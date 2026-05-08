// Step 1: Module Declaration
module traffic_light (
    input rst_n, 
    input clk, 
    input pass_request,
    output wire[7:0] clock,
    output reg red,
    output reg yellow,
    output reg green
);

// Step 2: Parameter Declaration
parameter idle = 2'd0, 
           s1_red = 2'd1, 
           s2_yellow = 2'd2, 
           s3_green = 2'd3;

// Step 3: Register and Wire Declaration
reg [7:0] cnt;
reg [1:0] state;
reg p_red, p_yellow, p_green;

// Step 4: State Transition Logic
// This always block is responsible for the state transition logic.
// It uses a case statement to handle different states.
always @(posedge clk or negedge rst_n) begin
    // Step 4a: Reset condition
    if (!rst_n) begin
        state <= idle;
        p_red <= 1'b0;
        p_yellow <= 1'b0;
        p_green <= 1'b0;
    end else begin
        // Step 4b: State transition logic
        case (state)
            idle: begin
                // Step 4c: idle state
                p_red <= 1'b0;
                p_yellow <= 1'b0;
                p_green <= 1'b0;
                state <= s1_red;
            end
            s1_red: begin
                // Step 4d: s1_red state
                p_red <= 1'b1;
                p_yellow <= 1'b0;
                p_green <= 1'b0;
                if (cnt == 10) begin
                    // Fix: Transition to green state when counter reaches 10
                    state <= s3_green;
                end else begin
                    state <= s1_red;
                end
            end
            s2_yellow: begin
                // Step 4e: s2_yellow state
                p_red <= 1'b0;
                p_yellow <= 1'b1;
                p_green <= 1'b0;
                if (cnt == 5) begin
                    // Fix: Transition to red state when counter reaches 5
                    state <= s1_red;
                end else begin
                    state <= s2_yellow;
                end
            end
            s3_green: begin
                // Step 4f: s3_green state
                p_red <= 1'b0;
                p_yellow <= 1'b0;
                p_green <= 1'b1;
                if (pass_request && p_green) begin
                    // Fix: Transition to yellow state when pass_request is asserted
                    state <= s2_yellow;
                end else if (cnt == 60) begin
                    // Fix: Transition to yellow state when counter reaches 60
                    state <= s2_yellow;
                end else begin
                    state <= s3_green;
                end
            end
        endcase
    end
end

// Step 5: Counting Logic
// This always block handles the counting logic of the internal counter (cnt).
always @(posedge clk or negedge rst_n) begin
    // Step 5a: Reset condition
    if (!rst_n) begin
        cnt <= 0; // Fix: Initialize counter to 0
    end else if (state == s1_red && cnt == 10) begin
        // Fix: Reset counter when transitioning from red to green
        cnt <= 0;
    end else if (state == s3_green && (cnt == 60 || (pass_request && p_green))) begin
        // Fix: Reset counter when transitioning from green to yellow
        cnt <= 0;
    end else if (state == s2_yellow && cnt == 5) begin
        // Fix: Reset counter when transitioning from yellow to red
        cnt <= 0;
    end else begin
        // Fix: Increment counter
        cnt <= cnt + 1;
    end
end

// Step 6: Output Signal Assignment
// This always block assigns the previous values (p_red, p_yellow, p_green) to the output signals (red, yellow, green).
always @(posedge clk or negedge rst_n) begin
    // Step 6a: Reset condition
    if (!rst_n) begin
        red <= 1'b0;
        yellow <= 1'b0;
        green <= 1'b0;
    end else begin
        // Step 6b: Output signal assignment
        red <= p_red;
        yellow <= p_yellow;
        green <= p_green;
    end
end

// Step 7: Assign Statement
// This assign statement assigns the value of the internal counter (cnt) to the output clock.
assign clock = cnt;

endmodule