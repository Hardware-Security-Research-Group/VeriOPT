// Module to compute reciprocal for fixed-point arithmetic
module reciprocal #(parameter DATA_WIDTH = 16, parameter FRAC = 8) (
    input [DATA_WIDTH-1:0] din,
    output [2*DATA_WIDTH-1:0] dout
);
    assign dout = (1 << (2 * FRAC)) / din; // Compute reciprocal
endmodule

// Gauss-Seidel Solver for a 2x2 Linear System
module gauss_seidel_2x2_solver #(
    parameter DATA_WIDTH = 16,
    parameter FRAC = 8,
    parameter MAX_ITER = 100 // Preset number of iterations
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

    // FSM state definitions
    localparam IDLE = 2'b00, CALC = 2'b01, DONE = 2'b10;
    reg [1:0] state, next_state;

    // Registers for internal computations
    reg [DATA_WIDTH-1:0] x1_next, x2_next;
    reg [2*DATA_WIDTH-1:0] inv_a11, inv_a22;
    integer iteration_count;

    // Wires for fixed-point scaling
    wire [2*DATA_WIDTH-1:0] a11_scaled, a12_scaled, a21_scaled, a22_scaled, b1_scaled, b2_scaled;

    // Instantiate reciprocal modules for inv_a11 and inv_a22
    reciprocal #(DATA_WIDTH, FRAC) inv_a11_calc (.din(a11), .dout(inv_a11));
    reciprocal #(DATA_WIDTH, FRAC) inv_a22_calc (.din(a22), .dout(inv_a22));

    // Scaling inputs
    assign a11_scaled = a11 << FRAC;
    assign a12_scaled = a12 << FRAC;
    assign a21_scaled = a21 << FRAC;
    assign a22_scaled = a22 << FRAC;
    assign b1_scaled = b1 << FRAC;
    assign b2_scaled = b2 << FRAC;

    // FSM: Determine the next state
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            ready <= 0;
            x1 <= 0;
            x2 <= 0;
            iteration_count <= 0;
        end else begin
            state <= next_state; // Transition to the next state
            case (next_state)
                IDLE: begin
                    if (start) begin
                        x1 <= x1_init;
                        x2 <= x2_init;
                        iteration_count <= 0;
                    end
                end
                CALC: begin
                    if (iteration_count < MAX_ITER) begin
                        // Perform Gauss-Seidel iteration
                        x1_next <= (b1_scaled - (a12_scaled * x2) >> FRAC) * inv_a11 >> FRAC;
                        x2_next <= (b2_scaled - (a21_scaled * x1_next) >> FRAC) * inv_a22 >> FRAC;
                        x1 <= x1_next;
                        x2 <= x2_next;
                        iteration_count <= iteration_count + 1;
                    end else begin
                        next_state <= DONE; // Move to DONE state after max iterations
                    end
                end
                DONE: begin
                    ready <= 1; // Assert ready signal
                end
            endcase
        end
    end

    // FSM: Determine the next state
    always @(*) begin
        case (state)
            IDLE: next_state = start ? CALC : IDLE;
            CALC: next_state = (iteration_count < MAX_ITER) ? CALC : DONE;
            DONE: next_state = IDLE;
            default: next_state = IDLE;
        endcase
    end
endmodule