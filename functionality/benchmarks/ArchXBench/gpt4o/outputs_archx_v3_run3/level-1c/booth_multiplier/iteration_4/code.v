module booth_multiplier #(
    parameter N = 8
) (
    input clk,
    input rst,
    input start,
    input signed [N-1:0] A,
    input signed [N-1:0] B,
    output reg signed [2*N-1:0] product,
    output reg ready
);

    // Derived Parameters
    parameter PRODUCT_WIDTH = 2 * N;
    parameter COUNTER_WIDTH = $clog2(N + 1);

    // Internal Registers/Signals
    reg signed [PRODUCT_WIDTH:0] accumulator; // Extended accumulator (A + Q + Q-1)
    reg signed [N:0] multiplicand;            // Extended multiplicand to match accumulator size
    reg [COUNTER_WIDTH-1:0] counter;          // Iteration counter
    reg [1:0] state;                          // FSM state

    // State Definitions
    localparam IDLE = 2'b00;
    localparam MULTIPLY = 2'b01;
    localparam DONE = 2'b10;

    // Sequential Logic: State Machine and Operations
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Reset behavior to clear all registers and set to IDLE state
            accumulator <= 0;
            multiplicand <= 0;
            counter <= 0;
            state <= IDLE;
            product <= 0;
            ready <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Wait for start signal, load operands
                    ready <= 0;
                    if (start) begin
                        multiplicand <= {A[N-1], A}; // Sign-extend A
                        accumulator <= {{N{1'b0}}, B, 1'b0}; // Zero-extend B, append Q-1 as 0
                        counter <= N; // Set the counter
                        state <= MULTIPLY; // Move to MULTIPLY state
                    end
                end

                MULTIPLY: begin
                    // Execute Booth algorithm iterations
                    case ({accumulator[1:0]})
                        2'b01: accumulator[PRODUCT_WIDTH:N+1] <= accumulator[PRODUCT_WIDTH:N+1] + multiplicand; // Add multiplicand
                        2'b10: accumulator[PRODUCT_WIDTH:N+1] <= accumulator[PRODUCT_WIDTH:N+1] - multiplicand; // Subtract multiplicand
                        default: ;
                    endcase
                    // Fix: Correctly perform arithmetic right shift
                    accumulator <= {accumulator[PRODUCT_WIDTH], accumulator[PRODUCT_WIDTH:1]}; 
                    counter <= counter - 1;
                    if (counter == 0) begin
                        state <= DONE; // Transition to DONE state
                    end
                end

                DONE: begin
                    // Assert ready signal, output result
                    product <= accumulator[PRODUCT_WIDTH-1:0];
                    ready <= 1;
                    if (start == 0) begin
                        state <= IDLE; // Go back to IDLE once start is deasserted
                    end
                end

                default: state <= IDLE;
            endcase
        end
    end

endmodule