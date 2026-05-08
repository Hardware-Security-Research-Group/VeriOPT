`timescale 1ns/1ps

// Module for Configurable Parallel Shift-and-Add Integer Multiplier
module shift_add_mult #(
    parameter WIDTH = 16,
    parameter PARALLEL_OPS = 1,
    parameter SIGNED = 1
) (
    input clk,
    input rst,
    input start,
    input valid_in,
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    input signed_mode,
    output reg [2*WIDTH-1:0] result,
    output reg valid_out,
    output reg done,
    output reg busy
);

    // Internal parameters for FSM states
    parameter IDLE = 2'b00, LOAD = 2'b01, COMPUTE = 2'b10, DONE = 2'b11;

    // Internal Registers and Wires
    reg [2*WIDTH-1:0] accumulator; // Accumulates the partial products
    reg [WIDTH-1:0] multiplicand;  // Holds operand A
    reg [WIDTH-1:0] multiplier;    // Holds operand B
    reg [$clog2(WIDTH/PARALLEL_OPS)-1:0] cycle_count; // Tracks cycles
    reg [WIDTH-1:0] shift_register; // Current bits of multiplier
    reg [1:0] state; // FSM state
    reg [WIDTH-1:0] a_extended, b_extended; // Extended operands for signed multiplication

    // Step 3: Input Handling and Reset Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all registers and FSM state
            accumulator <= 0;
            multiplicand <= 0;
            multiplier <= 0;
            cycle_count <= 0;
            shift_register <= 0;
            state <= IDLE;
            valid_out <= 0;
            done <= 0;
            busy <= 0;
        end else begin
            case (state)
                // Step 4: FSM Logic - IDLE State
                IDLE: begin
                    valid_out <= 0;
                    done <= 0;
                    busy <= 0;
                    if (start && valid_in) begin
                        state <= LOAD;
                        busy <= 1;
                    end
                end

                // Step 4: FSM Logic - LOAD State
                LOAD: begin
                    // Fix: Handle signed multiplication by extending the sign bit
                    if (signed_mode) begin
                        a_extended <= {{(WIDTH){A[WIDTH-1]}}, A}; // Extend sign bit for A
                        b_extended <= {{(WIDTH){B[WIDTH-1]}}, B}; // Extend sign bit for B
                    end else begin
                        a_extended <= A;
                        b_extended <= B;
                    end
                    multiplicand <= a_extended;
                    multiplier <= b_extended;
                    accumulator <= 0;
                    cycle_count <= WIDTH / PARALLEL_OPS;
                    shift_register <= b_extended;
                    state <= COMPUTE;
                end

                // Step 4: FSM Logic - COMPUTE State
                COMPUTE: begin
                    // Fix: Correct partial sum calculation and alignment
                    integer i;
                    reg [2*WIDTH-1:0] partial_sum;
                    partial_sum = 0;
                    for (i = 0; i < PARALLEL_OPS; i = i + 1) begin
                        if (shift_register[i]) begin
                            // Properly align partial sums by adjusting the shift based on cycle
                            partial_sum = partial_sum + (multiplicand << (i + (WIDTH/PARALLEL_OPS - cycle_count) * PARALLEL_OPS));
                        end
                    end
                    accumulator = accumulator + partial_sum; // Accumulate partial sums
                    shift_register = shift_register >> PARALLEL_OPS; // Shift multiplier bits
                    cycle_count = cycle_count - 1;
                    if (cycle_count == 0) begin
                        state <= DONE;
                    end
                end

                // Step 4: FSM Logic - DONE State
                DONE: begin
                    result <= accumulator; // Output the final accumulated result
                    valid_out <= 1;
                    done <= 1;
                    busy <= 0;
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule