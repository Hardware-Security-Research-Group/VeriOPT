`timescale 1ns/1ns

// Helper module to compute reciprocal with parameterization
module reciprocal #(
    parameter DATA_WIDTH = 16, // Fix: Define DATA_WIDTH as a parameter
    parameter FRAC = 8         // Fix: Define FRAC as a parameter
)(
    input [DATA_WIDTH-1:0] value,
    output reg [DATA_WIDTH-1:0] result
);
    always @(*) begin
        // Compute reciprocal using fixed-point arithmetic
        result = (1 << (2*FRAC)) / value;
    end
endmodule

// Main module for Gauss-Seidel Solver with parameter definitions
module gauss_seidel_2x2_solver #(
    parameter DATA_WIDTH = 16, // Fix: Define DATA_WIDTH as a parameter
    parameter FRAC = 8         // Fix: Define FRAC as a parameter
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

    // State definitions for FSM
    typedef enum reg [1:0] {IDLE, INIT, CALC, DONE} state_t;
    state_t state;

    // Internal registers for storing current estimates
    reg [DATA_WIDTH-1:0] x1_reg, x2_reg;
    reg [DATA_WIDTH-1:0] inv_a11, inv_a22;
    reg [DATA_WIDTH-1:0] x1_next, x2_next;

    // Reciprocal results
    wire [DATA_WIDTH-1:0] inv_a11_result, inv_a22_result;

    // Instantiate reciprocals with parameterized module
    reciprocal #(.DATA_WIDTH(DATA_WIDTH), .FRAC(FRAC)) reciprocal_a11 (
        .value(a11), 
        .result(inv_a11_result)
    );
    reciprocal #(.DATA_WIDTH(DATA_WIDTH), .FRAC(FRAC)) reciprocal_a22 (
        .value(a22), 
        .result(inv_a22_result)
    );

    // Iteration count
    reg [3:0] iteration_count; // Assuming a small iteration limit

    // FSM logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            x1 <= 0;
            x2 <= 0;
            ready <= 0;
            x1_reg <= 0; // Ensure registers are initialized
            x2_reg <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        // Latch inputs at start
                        x1_reg <= x1_init;
                        x2_reg <= x2_init;
                        inv_a11 <= inv_a11_result;
                        inv_a22 <= inv_a22_result;
                        iteration_count <= 0;
                        state <= INIT;
                    end
                end

                INIT: begin
                    // Move to calculation state
                    state <= CALC;
                end

                CALC: begin
                    // Calculate x1_next and x2_next using fixed-point arithmetic
                    x1_next <= ((b1 - ((a12 * x2_reg) >> FRAC)) * inv_a11) >> FRAC;
                    x2_next <= ((b2 - ((a21 * x1_next) >> FRAC)) * inv_a22) >> FRAC;
                    
                    // Update registers with next values
                    x1_reg <= x1_next;
                    x2_reg <= x2_next;

                    // Increment iteration count
                    iteration_count <= iteration_count + 1;

                    // Check if iteration limit reached
                    if (iteration_count == 10) begin // Assume 10 iterations
                        state <= DONE;
                    end
                end

                DONE: begin
                    // Output results and set ready flag
                    x1 <= x1_reg;
                    x2 <= x2_reg;
                    ready <= 1;
                    // Remain in DONE state until reset
                end
            endcase
        end
    end

endmodule