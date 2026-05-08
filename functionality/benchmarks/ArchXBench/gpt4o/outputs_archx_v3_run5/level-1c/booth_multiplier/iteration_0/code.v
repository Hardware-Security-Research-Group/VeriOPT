// Booth Multiplier Implementation in Verilog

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
    reg signed [PRODUCT_WIDTH:0] accumulator; // Step 2: Extended accumulator
    reg signed [N-1:0] multiplicand;          // Step 2: Copy of input A
    reg signed [N-1:0] multiplier;            // Step 2: Copy of input B
    reg [COUNTER_WIDTH-1:0] counter;          // Step 2: Iteration counter
    reg [1:0] state;                          // Step 2: FSM state
    reg signed [N:0] booth_bits;              // Step 2: For Booth's algorithm

    // State Encoding
    localparam IDLE = 2'd0;
    localparam MULTIPLY = 2'd1;
    localparam DONE = 2'd2;

    // Synchronous Reset Behavior
    always @(posedge clk) begin
        if (rst) begin
            // Step 3: Reset all internal registers
            accumulator <= 0;
            product <= 0;
            ready <= 0;
            state <= IDLE;
            counter <= 0;
            multiplicand <= 0;
            multiplier <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Step 4: IDLE state logic
                    ready <= 0;
                    if (start) begin
                        multiplicand <= A;
                        multiplier <= B;
                        accumulator <= 0;
                        accumulator[N-1:0] <= B;
                        booth_bits <= {B, 1'b0};
                        counter <= N;
                        state <= MULTIPLY;
                    end
                end

                MULTIPLY: begin
                    // Step 5: Booth's Algorithm Execution
                    case (booth_bits[1:0])
                        2'b01: accumulator[PRODUCT_WIDTH-1:N] <= accumulator[PRODUCT_WIDTH-1:N] + multiplicand;
                        2'b10: accumulator[PRODUCT_WIDTH-1:N] <= accumulator[PRODUCT_WIDTH-1:N] - multiplicand;
                        default: /* No operation */;
                    endcase
                    accumulator <= {accumulator[PRODUCT_WIDTH-1], accumulator[PRODUCT_WIDTH:1]}; // Arithmetic right shift
                    booth_bits <= {accumulator[1:0], booth_bits[N:2]};
                    counter <= counter - 1;

                    if (counter == 0) begin
                        state <= DONE;
                    end
                end

                DONE: begin
                    // Step 6: Output and Control Logic
                    product <= accumulator[PRODUCT_WIDTH-1:0];
                    ready <= 1;
                    if (start) begin
                        state <= IDLE; // Ready for a new multiplication cycle
                    end
                end
            endcase
        end
    end
endmodule