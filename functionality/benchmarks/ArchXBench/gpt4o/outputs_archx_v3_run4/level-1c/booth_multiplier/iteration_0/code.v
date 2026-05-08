module booth_multiplier #(parameter N = 8) (
    input clk,
    input rst,
    input start,
    input signed [N-1:0] A,
    input signed [N-1:0] B,
    output reg signed [2*N-1:0] product,
    output reg ready
);

    // Derived parameters
    parameter PRODUCT_WIDTH = 2 * N;
    parameter COUNTER_WIDTH = $clog2(N + 1);

    // Internal registers and signals
    reg signed [PRODUCT_WIDTH:0] accumulator;  // Accumulator for partial results
    reg signed [N-1:0] multiplicand;           // Copy of operand A
    reg [N:0] multiplier;                      // Copy of operand B with extra bit for Booth's algorithm
    reg [COUNTER_WIDTH-1:0] counter;           // Iteration counter
    reg [1:0] state;                           // FSM state
    
    // FSM State encoding
    localparam IDLE = 2'b00;
    localparam MULTIPLY = 2'b01;
    localparam DONE = 2'b10;

    // Step 2: Implement FSM and control logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 5: Reset logic
            state <= IDLE;
            product <= 0;
            ready <= 0;
            accumulator <= 0;
            multiplicand <= 0;
            multiplier <= 0;
            counter <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Step 2a: Wait for the start signal
                    ready <= 0;
                    if (start) begin
                        // Load operands and reset counter
                        multiplicand <= A;
                        multiplier <= {B, 1'b0}; // Extra bit for Booth's algorithm
                        accumulator <= 0;
                        counter <= N;
                        state <= MULTIPLY;
                    end
                end

                MULTIPLY: begin
                    // Step 3: Booth algorithm implementation
                    case (multiplier[1:0])
                        2'b01: accumulator <= accumulator + {multiplicand, {N{1'b0}}};
                        2'b10: accumulator <= accumulator - {multiplicand, {N{1'b0}}};
                        default: accumulator <= accumulator; // No operation for 00 or 11
                    endcase
                    // Arithmetic right shift
                    multiplier <= {accumulator[0], multiplier[N:1]};
                    accumulator <= {accumulator[PRODUCT_WIDTH], accumulator[PRODUCT_WIDTH:1]};
                    counter <= counter - 1;

                    // Check if multiplication is complete
                    if (counter == 0)
                        state <= DONE;
                end

                DONE: begin
                    // Step 4: Output result and assert ready
                    product <= accumulator[PRODUCT_WIDTH:1]; // Signed product
                    ready <= 1;
                    state <= IDLE; // Ready for next operation
                end
            endcase
        end
    end
endmodule