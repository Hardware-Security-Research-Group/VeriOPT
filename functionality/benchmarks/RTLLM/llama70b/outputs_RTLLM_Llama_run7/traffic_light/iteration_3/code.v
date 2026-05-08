// Module traffic_light: A traffic light controller with pedestrian request
// Inputs:
//   clk: Clock signal
//   rst_n: Reset signal (active low)
//   pass_request: Pedestrian request signal
// Outputs:
//   clock: Output clock signal
//   red: Red light signal
//   yellow: Yellow light signal
//   green: Green light signal

module traffic_light(
    input clk,
    input rst_n,
    input pass_request,
    output wire [7:0] clock,
    output reg red,
    output reg yellow,
    output reg green
);

// Define parameters for different states of the traffic light controller
parameter idle = 2'd0;
parameter s1_red = 2'd1;
parameter s2_yellow = 2'd2;
parameter s3_green = 2'd3;

// Declare registers and wires
reg [7:0] cnt; // 8-bit register for the internal counter
reg [1:0] state; // 2-bit register to represent the current state
reg p_red, p_yellow, p_green; // 1-bit registers for next values of red, yellow, and green signals

// Implement state transition logic
// This always block is responsible for the state transition logic
always @(posedge clk or negedge rst_n) begin
    // Step 3a: Handle reset condition
    if (!rst_n) begin
        state <= idle; // Reset state to idle
        p_red <= 1'b0; // Reset red signal to 0
        p_yellow <= 1'b0; // Reset yellow signal to 0
        p_green <= 1'b0; // Reset green signal to 0
        red <= 1'b0; // Reset red signal to 0
        yellow <= 1'b0; // Reset yellow signal to 0
        green <= 1'b0; // Reset green signal to 0
        cnt <= 10; // Reset counter to 10
    end else begin
        // Step 3b: Handle different states
        case (state)
            idle: begin
                // Transition to s1_red state immediately
                state <= s1_red;
                p_red <= 1'b1;
                p_yellow <= 1'b0;
                p_green <= 1'b0;
                red <= 1'b1;
                yellow <= 1'b0;
                green <= 1'b0;
                cnt <= 10; // Reset counter to 10
            end
            s1_red: begin
                // Set red signal to 1 and wait for a count of 10
                p_red <= 1'b1;
                p_yellow <= 1'b0;
                p_green <= 1'b0;
                red <= 1'b1;
                yellow <= 1'b0;
                green <= 1'b0;
                if (cnt == 0) begin
                    // Transition to s3_green state
                    state <= s3_green;
                    p_red <= 1'b0;
                    p_yellow <= 1'b0;
                    p_green <= 1'b1;
                    red <= 1'b0;
                    yellow <= 1'b0;
                    green <= 1'b1;
                    cnt <= 60; // Reset counter to 60
                end else if (pass_request) begin
                    // Transition to s2_yellow state
                    state <= s2_yellow;
                    p_red <= 1'b0;
                    p_yellow <= 1'b1;
                    p_green <= 1'b0;
                    red <= 1'b0;
                    yellow <= 1'b1;
                    green <= 1'b0;
                    cnt <= 10; // Reset counter to 10
                end else begin
                    // Remain in s1_red state
                    state <= s1_red;
                end
            end
            s2_yellow: begin
                // Set yellow signal to 1 and wait for a count of 5
                p_red <= 1'b0;
                p_yellow <= 1'b1;
                p_green <= 1'b0;
                red <= 1'b0;
                yellow <= 1'b1;
                green <= 1'b0;
                if (cnt == 0) begin
                    // Transition to s1_red state
                    state <= s1_red;
                    p_red <= 1'b1;
                    p_yellow <= 1'b0;
                    p_green <= 1'b0;
                    red <= 1'b1;
                    yellow <= 1'b0;
                    green <= 1'b0;
                    cnt <= 10; // Reset counter to 10
                end else if (pass_request) begin
                    // Transition to s1_red state
                    state <= s1_red;
                    p_red <= 1'b1;
                    p_yellow <= 1'b0;
                    p_green <= 1'b0;
                    red <= 1'b1;
                    yellow <= 1'b0;
                    green <= 1'b0;
                    cnt <= 10; // Reset counter to 10
                end else begin
                    // Remain in s2_yellow state
                    state <= s2_yellow;
                end
            end
            s3_green: begin
                // Set green signal to 1 and wait for a count of 60
                p_red <= 1'b0;
                p_yellow <= 1'b0;
                p_green <= 1'b1;
                red <= 1'b0;
                yellow <= 1'b0;
                green <= 1'b1;
                if (cnt == 0) begin
                    // Transition to s2_yellow state
                    state <= s2_yellow;
                    p_red <= 1'b0;
                    p_yellow <= 1'b1;
                    p_green <= 1'b0;
                    red <= 1'b0;
                    yellow <= 1'b1;
                    green <= 1'b0;
                    cnt <= 5; // Reset counter to 5
                end else if (pass_request && cnt > 10) begin
                    // Set counter to 10
                    cnt <= 10;
                    // Transition to s2_yellow state
                    state <= s2_yellow;
                    p_red <= 1'b0;
                    p_yellow <= 1'b1;
                    p_green <= 1'b0;
                    red <= 1'b0;
                    yellow <= 1'b1;
                    green <= 1'b0;
                end else begin
                    // Remain in s3_green state
                    state <= s3_green;
                end
            end
        endcase
        // Decrement counter
        // Check if counter is greater than 0 before decrementing
        if (cnt > 0) begin
            cnt <= cnt - 1;
        end
    end
end

// Step 6: Assign output clock
// This assign statement assigns the value of the internal counter (cnt) to the output clock
assign clock = cnt;

endmodule