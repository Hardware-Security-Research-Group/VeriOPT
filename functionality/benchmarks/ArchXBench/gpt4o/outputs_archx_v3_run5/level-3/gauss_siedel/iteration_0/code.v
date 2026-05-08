// Define the Gauss-Seidel Solver module for a 2x2 linear system
module gauss_seidel_2x2_solver #(
    parameter DATA_WIDTH = 16, // Parameter for data width
    parameter FRAC = 8         // Parameter for fractional bits in fixed-point representation
)(
    input clk,                              // Clock signal
    input rst,                              // Reset signal
    input start,                            // Start signal
    input [DATA_WIDTH-1:0] a11,             // Coefficient a11
    input [DATA_WIDTH-1:0] a12,             // Coefficient a12
    input [DATA_WIDTH-1:0] a21,             // Coefficient a21
    input [DATA_WIDTH-1:0] a22,             // Coefficient a22
    input [DATA_WIDTH-1:0] b1,              // Right-hand side constant b1
    input [DATA_WIDTH-1:0] b2,              // Right-hand side constant b2
    input [DATA_WIDTH-1:0] x1_init,         // Initial guess for x1
    input [DATA_WIDTH-1:0] x2_init,         // Initial guess for x2
    output reg [DATA_WIDTH-1:0] x1,         // Solution output for x1
    output reg [DATA_WIDTH-1:0] x2,         // Solution output for x2
    output reg ready                        // Ready signal
);

    // Define the FSM states
    typedef enum reg [1:0] {
        IDLE = 2'b00,   // IDLE state
        CALC = 2'b01,   // CALC state
        DONE = 2'b10    // DONE state
    } state_t;
    
    state_t state;        // FSM state register
    reg [DATA_WIDTH-1:0] inv_a11, inv_a22; // Registers for inverse values
    reg [DATA_WIDTH-1:0] x1_temp, x2_temp; // Temporary registers for iterations
    reg [7:0] iter_count; // Iteration count register
    wire [DATA_WIDTH-1:0] x1_next, x2_next; // Wires for next iteration values
    
    // Precompute the inverses for a11 and a22
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            inv_a11 <= 0;
            inv_a22 <= 0;
            state <= IDLE;
            ready <= 0;
            iter_count <= 0;
            x1 <= 0;
            x2 <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        inv_a11 <= (1 << (2*FRAC)) / a11; // Compute inv_a11
                        inv_a22 <= (1 << (2*FRAC)) / a22; // Compute inv_a22
                        x1_temp <= x1_init;
                        x2_temp <= x2_init;
                        iter_count <= 0;
                        state <= CALC;
                    end
                end
                
                CALC: begin
                    if (iter_count < 100) begin // Fixed number of iterations
                        x1_temp <= (b1 - (a12 * x2_temp) >> FRAC) * inv_a11 >> FRAC; // Update x1
                        x2_temp <= (b2 - (a21 * x1_temp) >> FRAC) * inv_a22 >> FRAC; // Update x2
                        iter_count <= iter_count + 1;
                    end else begin
                        state <= DONE;
                    end
                end
                
                DONE: begin
                    x1 <= x1_temp; // Output the computed x1
                    x2 <= x2_temp; // Output the computed x2
                    ready <= 1;    // Set the ready signal
                end
            endcase
        end
    end
endmodule