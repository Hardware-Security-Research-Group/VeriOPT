module booth_multiplier #(
    parameter N = 8
) (
    input clk,                          // Clock signal
    input rst,                          // Synchronous reset (active high)
    input start,                        // Start multiplication (pulse to initiate)
    input signed [N-1:0] A,             // Operand A (multiplicand) - signed
    input signed [N-1:0] B,             // Operand B (multiplier) - signed
    output reg signed [2*N-1:0] product,// Output product - signed
    output reg ready                    // Multiplication complete (active high when result is valid)
);

    // Derived Parameters
    localparam PRODUCT_WIDTH = 2 * N;   // Width of the product result
    localparam COUNTER_WIDTH = $clog2(N+1); // Width of the iteration counter

    // Internal Registers
    reg signed [PRODUCT_WIDTH:0] accumulator;  // Extended accumulator (A + Q + Q-1)
    reg signed [N-1:0] multiplicand;           // Copy of input A
    reg [N:0] multiplier;                      // Copy of input B, extended by 1 bit
    reg [COUNTER_WIDTH-1:0] counter;           // Iteration counter
    reg [1:0] state;                           // FSM state

    // FSM States
    localparam IDLE = 2'b00;
    localparam MULTIPLY = 2'b01;
    localparam DONE = 2'b10;

    // Reset Logic
    always @(posedge clk) begin
        if (rst) begin
            // Synchronous reset: Initialize all registers and outputs
            accumulator <= 0;
            multiplicand <= 0;
            multiplier <= 0;
            counter <= 0;
            product <= 0;
            ready <= 0;
            state <= IDLE;
        end else begin
            case (state)
                IDLE: begin
                    // Wait for start signal
                    ready <= 0;
                    if (start) begin
                        // Initialize for multiplication
                        multiplicand <= A;
                        multiplier <= {B, 1'b0}; // Extend B by 1 bit for Booth's algorithm
                        accumulator <= 0; // Ensure accumulator starts at zero
                        counter <= N;
                        state <= MULTIPLY;
                    end
                end

                MULTIPLY: begin
                    // Booth's Algorithm Execution
                    case (multiplier[1:0])
                        2'b01: accumulator <= accumulator + {multiplicand, {N{1'b0}}}; // Add multiplicand
                        2'b10: accumulator <= accumulator - {multiplicand, {N{1'b0}}}; // Subtract multiplicand
                        default: ; // No operation
                    endcase
                    // Correct arithmetic right shift using '>>>' operator
                    {accumulator, multiplier} <= {accumulator[PRODUCT_WIDTH], accumulator, multiplier} >>> 1;
                    
                    // Decrement counter
                    counter <= counter - 1;
                    
                    if (counter == 0) begin
                        // If counter reaches zero, multiplication is complete
                        product <= accumulator[PRODUCT_WIDTH-1:0];
                        ready <= 1;
                        state <= DONE;
                    end
                end

                DONE: begin
                    // Assert ready signal and hold the product
                    ready <= 1;
                    if (!start) begin
                        // Wait for start signal to deassert before returning to IDLE
                        state <= IDLE;
                    end
                end
            endcase
        end
    end

endmodule