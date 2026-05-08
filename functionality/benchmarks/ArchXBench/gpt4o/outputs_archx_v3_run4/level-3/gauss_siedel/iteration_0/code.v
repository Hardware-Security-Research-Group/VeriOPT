`timescale 1ns/1ns

// Define the module for the Gauss-Seidel solver
module gauss_seidel_2x2_solver #(
    parameter DATA_WIDTH = 16,  // Configurable width for fixed-point representation
    parameter FRAC = 8          // Number of fractional bits in the fixed-point representation
)(
    input clk,
    input rst,
    input start,
    input [DATA_WIDTH-1:0] a11,
    input [DATA_WIDTH-1:0] a12,
    input [DATA_WIDTH-1:0] a21,
    input [DATA_WIDTH-1:0] a22,
    input [DATA_WIDTH-1:0] b1,
    input [DATA_WIDTH-1:0] b2,
    input [DATA_WIDTH-1:0] x1_init,
    input [DATA_WIDTH-1:0] x2_init,
    output reg [DATA_WIDTH-1:0] x1,
    output reg [DATA_WIDTH-1:0] x2,
    output reg ready
);

    // FSM state declaration
    typedef enum reg [1:0] {
        IDLE = 2'b00,
        INIT = 2'b01,
        CALC = 2'b10,
        DONE = 2'b11
    } state_t;
    
    state_t state;  // Current state of the FSM

    // Internal registers
    reg [DATA_WIDTH-1:0] a11_inv, a22_inv;  // Inverses of a11 and a22
    reg [DATA_WIDTH-1:0] x1_next, x2_next;  // Next iteration values
    reg [31:0] iteration_count;             // Iteration counter

    // Step 4: Precompute the reciprocal for a11 and a22
    function [DATA_WIDTH-1:0] reciprocal;
        input [DATA_WIDTH-1:0] a;
        begin
            reciprocal = (1 << (2 * FRAC)) / a;  // Compute reciprocal with scaling
        end
    endfunction

    // Sequential logic for FSM and operations
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 3: Reset condition - Clear all registers
            state <= IDLE;
            x1 <= 0;
            x2 <= 0;
            ready <= 0;
            iteration_count <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Step 3: Wait for start signal
                    ready <= 0;
                    if (start) begin
                        state <= INIT;
                    end
                end

                INIT: begin
                    // Step 4: Latch inputs and initialize variables
                    a11_inv <= reciprocal(a11);
                    a22_inv <= reciprocal(a22);
                    x1 <= x1_init;
                    x2 <= x2_init;
                    iteration_count <= 0;
                    state <= CALC;
                end

                CALC: begin
                    // Step 5: Perform iterative calculations
                    x1_next <= ((b1 - ((a12 * x2) >> FRAC)) * a11_inv) >> FRAC;
                    x2_next <= ((b2 - ((a21 * x1_next) >> FRAC)) * a22_inv) >> FRAC;
                    x1 <= x1_next;
                    x2 <= x2_next;
                    iteration_count <= iteration_count + 1;

                    // Check if we have reached the iteration limit
                    if (iteration_count >= 32'd100) begin  // Assuming 100 iterations as a preset limit
                        state <= DONE;
                    end
                end

                DONE: begin
                    // Step 6: Output result and assert ready
                    ready <= 1;
                    // Hold outputs until reset
                end
            endcase
        end
    end
endmodule