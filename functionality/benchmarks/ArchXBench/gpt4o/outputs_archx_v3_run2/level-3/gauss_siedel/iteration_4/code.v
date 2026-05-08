module gauss_seidel_2x2_solver#(
    parameter DATA_WIDTH = 32,  // Increased DATA_WIDTH for wider range of values
    parameter FRAC = 16         // Increased FRAC for higher precision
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

    // FSM State Definitions
    typedef enum logic [1:0] {
        IDLE = 2'b00,
        CALC = 2'b01,
        DONE = 2'b10
    } state_t;
    
    // State register
    state_t state;

    // Internal registers for iteration
    reg [DATA_WIDTH-1:0] x1_reg, x2_reg;
    reg [2*DATA_WIDTH-1:0] inv_a11, inv_a22;
    reg [DATA_WIDTH-1:0] x1_next, x2_next;
    reg [7:0] iteration_count; // Assuming max 256 iterations

    // Convergence check variables
    reg [DATA_WIDTH-1:0] threshold = 1 << (FRAC - 8); // Adjusted convergence threshold

    // Step 3: Calculate Inverse Coefficients
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            inv_a11 <= 0;
            inv_a22 <= 0;
        end else if (state == IDLE && start) begin
            inv_a11 <= (1 << (2*FRAC)) / a11;  // Correctly manage scaling
            inv_a22 <= (1 << (2*FRAC)) / a22;  // Correctly manage scaling
        end
    end

    // FSM logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            x1_reg <= 0;
            x2_reg <= 0;
            x1 <= 0;
            x2 <= 0;
            ready <= 0;
            iteration_count <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Step 4: IDLE State
                    if (start) begin
                        x1_reg <= x1_init;
                        x2_reg <= x2_init;
                        iteration_count <= 0;
                        state <= CALC;
                    end
                end

                CALC: begin
                    // Step 4: CALC State
                    // Updated intermediate calculations with larger bit-width
                    reg [2*DATA_WIDTH-1:0] temp1, temp2;
                    temp1 = (b1 - ((a12 * x2_reg) >> FRAC)) * inv_a11;
                    temp2 = (b2 - ((a21 * x1_next) >> FRAC)) * inv_a22;
                    
                    // Ensure correct scaling
                    x1_next = temp1 >> FRAC;
                    x2_next = temp2 >> FRAC;

                    // Ensure x2 is updated properly
                    x1_reg <= x1_next;
                    x2_reg <= x2_next;

                    // Convergence check
                    if (((x1_next - x1_reg) < threshold) && ((x2_next - x2_reg) < threshold)) begin
                        state <= DONE;
                    end else begin
                        iteration_count <= iteration_count + 1;
                        if (iteration_count == 8'd250) begin  // Increased iteration limit
                            state <= DONE;
                        end
                    end
                end

                DONE: begin
                    // Step 4: DONE State
                    x1 <= x1_reg;
                    x2 <= x2_reg;
                    ready <= 1;
                    // Remain in DONE state until reset
                end
            endcase
        end
    end
endmodule