module gauss_seidel_2x2_solver #(
    parameter DATA_WIDTH = 32,  // Updated bit-width for fixed-point
    parameter FRAC = 16,        // Number of fractional bits in fixed-point
    parameter MAX_ITER = 100    // Maximum number of iterations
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
    typedef enum logic [1:0] {
        IDLE = 2'b00,
        CALC = 2'b01,
        DONE = 2'b10
    } fsm_state_type;

    fsm_state_type fsm_state;

    // Registers and wires for computation
    reg [DATA_WIDTH-1:0] x1_curr, x2_curr;
    reg [DATA_WIDTH-1:0] iteration_count;
    wire [2*DATA_WIDTH-1:0] product1, product2, product3, product4;
    wire [DATA_WIDTH-1:0] inv_a11, inv_a22;
    reg [DATA_WIDTH-1:0] x1_next, x2_next;

    // Compute inverses using the reciprocal function
    assign inv_a11 = (1 << (2*FRAC)) / a11;
    assign inv_a22 = (1 << (2*FRAC)) / a22;

    // Fixed-point multiplication products
    assign product1 = a12 * x2_curr;
    assign product2 = b1 - (product1 >> FRAC);
    assign x1_next = (product2 * inv_a11) >> FRAC;

    assign product3 = a21 * x1_next;
    assign product4 = b2 - (product3 >> FRAC);
    assign x2_next = (product4 * inv_a22) >> FRAC;

    // FSM and iterative computation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Ensure all registers are reset correctly
            fsm_state <= IDLE;
            x1_curr <= 0;
            x2_curr <= 0;
            iteration_count <= 0;
            ready <= 0;
        end else begin
            case (fsm_state)
                IDLE: begin
                    // Wait for start signal
                    if (start) begin
                        // Fix: Correctly initialize x1_curr and x2_curr
                        x1_curr <= x1_init;
                        x2_curr <= x2_init;
                        iteration_count <= 0;
                        ready <= 0;
                        fsm_state <= CALC;
                    end
                end

                CALC: begin
                    // Perform Gauss-Seidel iteration
                    x1_curr <= x1_next;
                    x2_curr <= x2_next;

                    iteration_count <= iteration_count + 1;
                    // Check if the maximum iteration limit is reached
                    if (iteration_count >= MAX_ITER) begin
                        fsm_state <= DONE;
                    end
                end

                DONE: begin
                    // Output final result and assert ready
                    x1 <= x1_curr;
                    x2 <= x2_curr;
                    ready <= 1;
                    // Hold outputs until reset
                end
            endcase
        end
    end

endmodule