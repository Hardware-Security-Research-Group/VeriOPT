`timescale 1ns / 1ps

// Module for the parallel shift-and-add integer multiplier
module shift_add_mult #(
    parameter WIDTH = 16,          // Bit width of input operands
    parameter PARALLEL_OPS = 1,    // Number of shift-add operations per cycle
    parameter SIGNED = 1           // Enable signed operation by default
) (
    input clk,                     // Clock signal
    input rst,                     // Synchronous reset
    input start,                   // Start multiplication
    input valid_in,                // Input valid
    input [WIDTH-1:0] A,           // Operand A (multiplicand)
    input [WIDTH-1:0] B,           // Operand B (multiplier)
    input signed_mode,             // 0: unsigned, 1: signed multiplication
    output reg [2*WIDTH-1:0] result, // Output product
    output reg valid_out,          // Output valid
    output reg done,               // Multiplication complete
    output reg busy                // FSM busy indicator
);

    // State Machine Definition
    typedef enum reg [1:0] {
        IDLE = 2'b00,
        LOAD = 2'b01,
        CALCULATE = 2'b10,
        DONE = 2'b11
    } state_t;

    reg [WIDTH-1:0] multiplicand, multiplier;
    reg [2*WIDTH-1:0] accumulator;
    reg [$clog2(WIDTH/PARALLEL_OPS):0] cycle_count; // Adjusted for proper width
    state_t state, next_state;
    reg [PARALLEL_OPS-1:0] multiplier_bits;
    reg [2*WIDTH-1:0] shifted_multiplicand;
    reg [2*WIDTH:0] carry; // Extended width for carry handling

    // Initialize state and registers
    initial begin
        state = IDLE;
        result = 0;
        valid_out = 0;
        done = 0;
        busy = 0;
        accumulator = 0;
        multiplicand = 0;
        multiplier = 0;
        carry = 0;
    end

    // FSM Logic with reset handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;              // Reset state to IDLE
            accumulator <= 0;           // Reset accumulator
            multiplicand <= 0;          // Reset multiplicand
            multiplier <= 0;            // Reset multiplier
            carry <= 0;                 // Reset carry
            cycle_count <= 0;           // Reset cycle count
        end else begin
            state <= next_state;        // Move to the next state
        end
    end

    // Next State Logic and Output Logic
    always @(*) begin
        // Default values for control signals
        next_state = state;
        valid_out = 0;
        done = 0;
        busy = 0;

        case (state)
            IDLE: begin
                busy = 0;
                if (start) begin
                    next_state = LOAD;  // Transition to LOAD state on start
                end
            end

            LOAD: begin
                busy = 1;
                multiplicand = A;        // Load A into multiplicand
                multiplier = B;          // Load B into multiplier
                accumulator = 0;         // Reset accumulator
                carry = 0;               // Reset carry
                cycle_count = WIDTH / PARALLEL_OPS; // Initialize cycle count

                // Check for signed mode and adjust values
                if (signed_mode && SIGNED) begin
                    if (A[WIDTH-1]) multiplicand = ~A + 1;
                    if (B[WIDTH-1]) multiplier = ~B + 1;
                end

                next_state = CALCULATE;  // Transition to CALCULATE state
            end

            CALCULATE: begin
                busy = 1;
                
                // Extract PARALLEL_OPS bits from the multiplier
                multiplier_bits = multiplier[PARALLEL_OPS-1:0];
                
                // Shift the multiplicand for the current cycle
                shifted_multiplicand = multiplicand << ((WIDTH / PARALLEL_OPS - cycle_count) * PARALLEL_OPS);
                
                // Calculate the partial sum for the extracted bits
                {carry, shifted_multiplicand} = multiplier_bits * shifted_multiplicand;
                
                // Update the accumulator with the partial sum and carry
                accumulator = accumulator + shifted_multiplicand + carry;

                // Decrement cycle count
                cycle_count = cycle_count - 1;
                if (cycle_count == 0) begin
                    next_state = DONE;  // Transition to DONE state when complete
                end
            end

            DONE: begin
                busy = 0;
                valid_out = 1;           // Set valid output
                result = accumulator;    // Assign result
                done = 1;                // Indicate completion
                next_state = IDLE;       // Transition back to IDLE
            end
        endcase
    end

endmodule