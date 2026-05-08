module booth_multiplier #(
    parameter N = 8  // Operand bit-width
) (
    input clk,                   // Clock signal
    input rst,                   // Synchronous reset (active high)
    input start,                 // Start multiplication (pulse to initiate)
    input signed [N-1:0] A,      // Operand A (multiplicand) - signed
    input signed [N-1:0] B,      // Operand B (multiplier) - signed
    output reg signed [2*N-1:0] product, // Output product - signed
    output reg ready             // Multiplication complete (active high when result is valid)
);

    // Derived parameters
    localparam PRODUCT_WIDTH = 2 * N;     // Width of the product result
    localparam COUNTER_WIDTH = $clog2(N+1); // Width of the iteration counter

    // Internal Registers and Signals
    reg signed [PRODUCT_WIDTH:0] accumulator; // Extended accumulator (A + Q + Q-1)
    reg [N-1:0] multiplicand;                 // Copy of input A
    reg [N:0] multiplier;                     // Copy of input B with extra bit for Booth's algorithm
    reg [COUNTER_WIDTH-1:0] counter;          // Iteration counter

    // State Machine States
    typedef enum reg [1:0] {IDLE, MULTIPLY, DONE} state_t;
    state_t state;

    // State Machine Implementation
    always @(posedge clk) begin
        if (rst) begin
            // Fix: Correct Reset Logic
            accumulator <= 0;
            multiplicand <= 0;
            multiplier <= 0;
            counter <= 0;
            state <= IDLE;
            product <= 0;
            ready <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Fix: Ensure correct state transition from IDLE to MULTIPLY
                    if (start) begin
                        multiplicand <= A;
                        multiplier <= {B, 1'b0}; // Fix: Initialize multiplier with extra 0 for Booth
                        accumulator <= 0;
                        counter <= N;
                        state <= MULTIPLY;
                        ready <= 0;
                    end
                end

                MULTIPLY: begin
                    // Fix: Correct Booth's multiplication logic
                    if (counter > 0) begin
                        case ({multiplier[1:0]})
                            2'b01: accumulator[2*N-1:N] <= accumulator[2*N-1:N] + multiplicand; // Add
                            2'b10: accumulator[2*N-1:N] <= accumulator[2*N-1:N] - multiplicand; // Subtract
                            default: ; // No operation
                        endcase
                        // Fix: Correct Arithmetic Right Shift
                        accumulator <= {accumulator[2*N-1], accumulator[2*N-1:1]};
                        multiplier <= {accumulator[0], multiplier[N:1]};
                        counter <= counter - 1;
                    end else begin
                        state <= DONE;
                    end
                end

                DONE: begin
                    // Fix: Ensure correct output and ready signal
                    product <= accumulator[2*N-1:0];
                    ready <= 1;
                    if (!start) begin  // Wait for new start signal
                        state <= IDLE;
                    end
                end

                default: state <= IDLE;
            endcase
        end
    end

endmodule