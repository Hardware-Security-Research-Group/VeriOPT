// Step 1: Define the Parameters and Derived Parameters
module booth_multiplier #(
    parameter N = 8
) (
    input clk,
    input rst,
    input start,
    input signed [N-1:0] A,
    input signed [N-1:0] B,
    output reg signed [2*N-1:0] product,
    output reg ready
);

// Step 2: Design the Booth Multiplier Module
reg [2*N:0] accumulator; // Extended accumulator (A + Q + Q-1)
reg [N-1:0] multiplicand; // Copy of input A
reg [N-1:0] multiplier; // Copy of input B
reg [$clog2(N+1)-1:0] counter; // Iteration counter
reg [1:0] state; // FSM state (IDLE, MULTIPLY, DONE)

// Step 3: Implement the Finite State Machine (FSM)
always @(*) begin
    case (state)
        2'd0: begin // IDLE state
            // Step 4: Load operands
            multiplicand = A;
            multiplier = B;
            // Step 5: Reset the accumulator and counter
            accumulator = 0;
            counter = 0;
        end
        2'd1: begin // MULTIPLY state
            // Step 6: Implement the Booth algorithm
            if (multiplier[N-1] == 0 && multiplier[N-2] == 0) begin
                // No operation (shift only)
                accumulator = {accumulator[2*N-1:1], 0};
            end else if (multiplier[N-1] == 0 && multiplier[N-2] == 1) begin
                // Add multiplicand
                accumulator = accumulator + multiplicand;
                accumulator = {accumulator[2*N-1:1], 0};
            end else if (multiplier[N-1] == 1 && multiplier[N-2] == 0) begin
                // Subtract multiplicand
                accumulator = accumulator - multiplicand;
                accumulator = {accumulator[2*N-1:1], 0};
            end else begin
                // No operation (shift only)
                accumulator = {accumulator[2*N-1:1], 0};
            end
            // Step 7: Update the counter and multiplier
            counter = counter + 1;
            multiplier = {multiplier[N-2:0], 0};
        end
        2'd2: begin // DONE state
            // Step 8: Assert the ready signal and output the result
            ready = 1;
            product = accumulator[2*N-1:0];
        end
    endcase
end

// Step 9: Implement the state transitions
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 2'd0; // Reset the state machine to IDLE state
        ready <= 0; // Reset the ready signal
        product <= 0; // Reset the product output
    end else begin
        case (state)
            2'd0: begin // IDLE state
                if (start) begin
                    state <= 2'd1; // Transition to MULTIPLY state
                end
            end
            2'd1: begin // MULTIPLY state
                if (counter == N) begin
                    state <= 2'd2; // Transition to DONE state
                end
            end
            2'd2: begin // DONE state
                state <= 2'd0; // Transition back to IDLE state
                ready <= 0; // Reset the ready signal
            end
        endcase
    end
end

endmodule