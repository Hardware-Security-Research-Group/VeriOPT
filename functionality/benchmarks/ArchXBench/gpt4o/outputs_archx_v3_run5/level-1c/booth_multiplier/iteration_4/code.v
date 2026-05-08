// Corrected Booth Multiplier Implementation in Verilog

module booth_multiplier #(
    parameter N = 8 // Configurable operand width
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
    localparam PRODUCT_WIDTH = 2*N;
    localparam COUNTER_WIDTH = $clog2(N+1);

    // Internal Registers/Signals
    reg signed [PRODUCT_WIDTH:0] accumulator; // Extended accumulator
    reg signed [N-1:0] multiplicand;          // Copy of input A
    reg [COUNTER_WIDTH-1:0] counter;          // Iteration counter
    reg [1:0] state;                          // FSM state
    reg signed [N:0] booth_bits;              // For Booth's algorithm

    // State Encoding
    localparam IDLE = 2'd0;
    localparam MULTIPLY = 2'd1;
    localparam DONE = 2'd2;

    // Synchronous Reset Behavior
    always @(posedge clk) begin
        if (rst) begin
            // Reset all internal registers
            accumulator <= 0;
            product <= 0;
            ready <= 0;
            state <= IDLE;
            counter <= 0;
            multiplicand <= 0;
        end else begin
            case (state)
                IDLE: begin
                    ready <= 0;
                    if (start) begin
                        multiplicand <= A;
                        booth_bits <= {B, 1'b0}; // Fix: Initialize booth_bits correctly with implicit zero
                        accumulator <= {N'd0, booth_bits}; // Fix: Initialize accumulator with booth_bits
                        counter <= N;
                        state <= MULTIPLY;
                    end
                end

                MULTIPLY: begin
                    // Booth's Algorithm Execution
                    case (booth_bits[1:0])
                        2'b01: accumulator[PRODUCT_WIDTH-1:N] <= accumulator[PRODUCT_WIDTH-1:N] + multiplicand;
                        2'b10: accumulator[PRODUCT_WIDTH-1:N] <= accumulator[PRODUCT_WIDTH-1:N] - multiplicand;
                        default: ; // Ensure no operation for 2'b00 and 2'b11 to avoid syntax errors
                    endcase
                    accumulator <= {accumulator[PRODUCT_WIDTH-1], accumulator[PRODUCT_WIDTH:1]}; // Arithmetic right shift
                    booth_bits <= {accumulator[1:0], booth_bits[N:2]}; // Fix: Correctly update booth_bits
                    counter <= counter - 1;

                    if (counter == 0) begin
                        product <= accumulator[PRODUCT_WIDTH-1:0]; // Fix: Correctly assign product
                        ready <= 1;
                        state <= DONE;
                    end
                end

                DONE: begin
                    ready <= 1;
                    if (start) begin
                        state <= IDLE; // Transition to IDLE for new cycle
                    end
                end
            endcase
        end
    end
endmodule