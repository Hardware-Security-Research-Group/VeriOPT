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
    reg signed [PRODUCT_WIDTH:0] accumulator; // Step 1: Extended accumulator
    reg signed [N-1:0] multiplicand;          // Step 1: Copy of input A
    reg signed [N-1:0] multiplier;            // Step 1: Copy of input B
    reg [COUNTER_WIDTH-1:0] counter;          // Step 1: Iteration counter
    reg [1:0] state;                          // Step 1: FSM state

    // FSM States
    localparam IDLE = 2'd0,
               MULTIPLY = 2'd1,
               DONE = 2'd2;

    // Step 3: Synchronous Reset and Initialization
    always @(posedge clk) begin
        if (rst) begin
            accumulator <= {PRODUCT_WIDTH{1'b0}};
            multiplicand <= {N{1'b0}};
            multiplier <= {N{1'b0}};
            counter <= 0;
            product <= {PRODUCT_WIDTH{1'b0}};
            ready <= 0;
            state <= IDLE;
        end else begin
            case (state)
                // Step 4: IDLE State Logic
                IDLE: begin
                    ready <= 0;
                    if (start) begin
                        multiplicand <= A;
                        multiplier <= B;
                        accumulator <= 0;
                        counter <= N;
                        state <= MULTIPLY;
                    end
                end

                // Step 5: MULTIPLY State Logic
                MULTIPLY: begin
                    case ({multiplier[0], accumulator[0]})
                        2'b01: accumulator <= accumulator + {multiplicand, {N{1'b0}}}; // Add
                        2'b10: accumulator <= accumulator - {multiplicand, {N{1'b0}}}; // Subtract
                        default: ; // No operation
                    endcase

                    // Step 6: Shift and Update Logic
                    accumulator <= accumulator >>> 1; // Arithmetic right shift
                    multiplier <= multiplier >> 1; // Logical right shift
                    counter <= counter - 1;

                    if (counter == 0)
                        state <= DONE;
                end

                // Step 7: DONE State Logic
                DONE: begin
                    product <= accumulator[PRODUCT_WIDTH-1:0];
                    ready <= 1;
                    if (!start) // Wait for new start signal
                        state <= IDLE;
                end
            endcase
        end
    end

endmodule