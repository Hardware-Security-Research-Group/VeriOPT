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

    // Derived parameters
    localparam PRODUCT_WIDTH = 2 * N;
    localparam COUNTER_WIDTH = $clog2(N + 1);

    // Internal Registers/Signals
    reg signed [PRODUCT_WIDTH:0] accumulator; // Extended accumulator for intermediate results
    reg signed [N-1:0] multiplicand;          // Copy of input A
    reg signed [N-1:0] multiplier;            // Copy of input B
    reg [COUNTER_WIDTH-1:0] counter;          // Iteration counter
    reg [1:0] state;                          // FSM state

    // FSM States
    localparam IDLE = 2'd0,
               MULTIPLY = 2'd1,
               DONE = 2'd2;

    // Synchronous Reset and Initialization
    always @(posedge clk) begin
        if (rst) begin
            // Fix: Properly initialize all registers on reset
            accumulator <= {PRODUCT_WIDTH{1'b0}};
            multiplicand <= {N{1'b0}};
            multiplier <= {N{1'b0}};
            counter <= 0;
            product <= {PRODUCT_WIDTH{1'b0}};
            ready <= 0;
            state <= IDLE; // Ensure FSM starts from IDLE state
        end else begin
            case (state)
                // IDLE State Logic
                IDLE: begin
                    ready <= 0; // Ensure ready is de-asserted in IDLE
                    if (start) begin
                        // Fix: Correctly load operands and initialize for multiplication
                        multiplicand <= A;
                        multiplier <= B;
                        accumulator <= 0;
                        counter <= N;
                        state <= MULTIPLY; // Transition to MULTIPLY state
                    end
                end

                // MULTIPLY State Logic
                MULTIPLY: begin
                    if (counter > 0) begin
                        // Fix: Correctly implement Booth's algorithm operations
                        case ({multiplier[0], accumulator[0]})
                            2'b01: accumulator <= accumulator + {multiplicand, {N{1'b0}}}; // Add operation
                            2'b10: accumulator <= accumulator - {multiplicand, {N{1'b0}}}; // Subtract operation
                            default: ; // No operation
                        endcase

                        // Fix: Properly shift accumulator and adjust multiplier
                        accumulator <= {accumulator[PRODUCT_WIDTH], accumulator[PRODUCT_WIDTH:1]}; // Arithmetic right shift
                        multiplier <= {accumulator[0], multiplier[N-1:1]}; // Shift multiplier and include new LSB
                        counter <= counter - 1; // Decrement counter
                    end else begin
                        state <= DONE; // Transition to DONE state when counter is zero
                    end
                end

                // DONE State Logic
                DONE: begin
                    // Fix: Correctly set product and ready signals
                    product <= accumulator[PRODUCT_WIDTH-1:0];
                    ready <= 1; // Assert ready signal
                    if (!start) // Wait for new start signal
                        state <= IDLE; // Return to IDLE state
                end
            endcase
        end
    end

endmodule