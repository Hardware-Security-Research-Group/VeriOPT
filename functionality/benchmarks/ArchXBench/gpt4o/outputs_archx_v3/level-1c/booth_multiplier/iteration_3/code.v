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
            // Fix: Initialize accumulator and counter to zero
            accumulator = {(2*N+1){1'b0}};
            counter = {($clog2(N+1)){1'b0}};
        end
        2'd1: begin // MULTIPLY state
            // Step 6: Implement the Booth algorithm
            if (counter < N) begin
                // Fix: Check if counter is less than N to prevent overflow
                if (multiplier[N-1] == 0 && multiplier[N-2] == 0) begin
                    // No operation (shift only)
                    // Fix: Shift accumulator to the right
                    accumulator = {accumulator[2*N-1:1], 1'b0};
                end else if (multiplier[N-1] == 0 && multiplier[N-2] == 1) begin
                    // Add multiplicand
                    // Fix: Add multiplicand to accumulator
                    accumulator = accumulator + multiplicand;
                    accumulator = {accumulator[2*N-1:1], 1'b0};
                end else if (multiplier[N-1] == 1 && multiplier[N-2] == 0) begin
                    // Subtract multiplicand
                    // Fix: Subtract multiplicand from accumulator
                    accumulator = accumulator - multiplicand;
                    accumulator = {accumulator[2*N-1:1], 1'b0};
                end else begin
                    // No operation (shift only)
                    // Fix: Shift accumulator to the right
                    accumulator = {accumulator[2*N-1:1], 1'b0};
                end
                // Fix: Increment counter
                counter = counter + 1;
                // Fix: Shift multiplier to the right
                multiplier = {multiplier[N-2:0], 1'b0};
            end else begin
                // Fix: Transition to DONE state when counter reaches N
                state = 2'd2;
            end
        end
        2'd2: begin // DONE state
            // Step 8: Assert the ready signal and output the result
            // Fix: Set ready signal to high
            ready = 1'b1;
            // Fix: Output result
            // Fix: Check for overflow
            if (accumulator[2*N] == 1'b1) begin
                // Fix: Handle overflow
                product = {(2*N){1'b1}};
            end else begin
                product = accumulator[2*N-1:0];
            end
        end
    endcase
end

// Step 9: Implement the state transitions
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Fix: Reset state machine to IDLE state
        state <= 2'd0;
        // Fix: Reset ready signal to low
        ready <= 1'b0;
        // Fix: Reset product to zero
        product <= {(2*N){1'b0}};
        // Fix: Reset accumulator and counter
        accumulator <= {(2*N+1){1'b0}};
        counter <= {($clog2(N+1)){1'b0}};
    end else begin
        case (state)
            2'd0: begin // IDLE state
                // Fix: Check if start signal is high
                if (start) begin
                    // Fix: Transition to MULTIPLY state
                    state <= 2'd1;
                end
            end
            2'd1: begin // MULTIPLY state
                // No need to do anything here, the state machine will transition to DONE state automatically
            end
            2'd2: begin // DONE state
                // Fix: Transition to IDLE state
                state <= 2'd0;
                // Fix: Reset ready signal to low
                ready <= 1'b0;
                // Fix: Add a small delay before resetting the ready signal
                #1;
                ready <= 1'b0;
            end
        endcase
    end
end

// Step 10: Input validation
always @(posedge clk) begin
    // Fix: Check if A and B are within valid range
    if (A < -128 || A > 127 || B < -128 || B > 127) begin
        // Fix: Handle invalid input
        product <= {(2*N){1'b0}};
        ready <= 1'b0;
    end
end

endmodule