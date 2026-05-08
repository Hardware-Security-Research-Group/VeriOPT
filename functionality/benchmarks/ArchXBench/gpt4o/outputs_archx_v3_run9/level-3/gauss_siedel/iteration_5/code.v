`timescale 1ns/1ns

// Module Declaration
module gauss_seidel_2x2_solver #(
    parameter DATA_WIDTH = 32, // Configurable bit-width for fixed-point representation
    parameter FRAC = 16,       // Number of fractional bits in fixed-point format
    parameter MAX_ITERATIONS = 100 // Maximum number of iterations for convergence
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

// States for FSM
localparam IDLE = 2'd0, CALC = 2'd1, DONE = 2'd2;

// Registers and Wires
reg [1:0] state;
reg [DATA_WIDTH-1:0] x1_current, x2_current;
reg [DATA_WIDTH*2-1:0] inv_a11, inv_a22; // Use wider registers to hold precise division results
reg [7:0] iteration_count;
reg [DATA_WIDTH*2-1:0] x1_next, x2_next; // Widen intermediate registers for calculations

// Step 2: Fixed-Point Arithmetic Preparation
// Compute reciprocal values for a11 and a22
always @(posedge clk or posedge rst) begin
    if (rst) begin
        inv_a11 <= 0;
        inv_a22 <= 0;
    end else if (start) begin
        inv_a11 <= (1 << (2*FRAC)) / a11; // Ensure precise division
        inv_a22 <= (1 << (2*FRAC)) / a22; // Ensure precise division
    end
end

// Step 3: FSM Design
always @(posedge clk or posedge rst) begin
    if (rst) begin
        state <= IDLE;
        iteration_count <= 0;
        x1_current <= 0;
        x2_current <= 0;
        ready <= 0;
    end else begin
        case (state)
            IDLE: begin
                if (start) begin
                    // Ensure initial values are latched correctly
                    x1_current <= x1_init;
                    x2_current <= x2_init;
                    iteration_count <= 0;
                    state <= CALC;
                end
                ready <= 0;
            end

            CALC: begin
                // Update next estimates using correct fixed-point scaling
                x1_next <= ((b1 - (a12 * x2_current)) * inv_a11) >> (2*FRAC); // Correct scaling
                x2_next <= ((b2 - (a21 * x1_next)) * inv_a22) >> (2*FRAC);    // Correct scaling
                
                // Update current estimates and ensure correct scaling to DATA_WIDTH
                x1_current <= x1_next[DATA_WIDTH-1:0];
                x2_current <= x2_next[DATA_WIDTH-1:0];
                
                iteration_count <= iteration_count + 1;
                
                if (iteration_count >= MAX_ITERATIONS) begin
                    state <= DONE;
                end
            end

            DONE: begin
                // Ensure outputs are assigned correctly
                x1 <= x1_current;
                x2 <= x2_current;
                ready <= 1;
            end
        endcase
    end
end

endmodule