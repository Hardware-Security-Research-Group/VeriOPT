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
localparam PRODUCT_WIDTH = 2 * N;
localparam COUNTER_WIDTH = $clog2(N + 1);

// Internal Registers
reg signed [PRODUCT_WIDTH:0] accumulator;  // Extended accumulator
reg [N-1:0] multiplicand;
reg [N-1:0] multiplier;
reg [COUNTER_WIDTH-1:0] counter;
reg [1:0] state;

// FSM States
localparam IDLE = 2'b00,
           MULTIPLY = 2'b01,
           DONE = 2'b10;

// State Machine and Booth Algorithm
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 3: Reset Logic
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
                // Step 4: Loading Operands
                if (start) begin
                    multiplicand <= A;
                    multiplier <= B;
                    accumulator <= 0;
                    counter <= N;
                    state <= MULTIPLY;
                    ready <= 0;
                end
            end
            
            MULTIPLY: begin
                // Step 5: Booth Algorithm Execution
                case ({multiplier[0], accumulator[0]})
                    2'b01: accumulator[PRODUCT_WIDTH-1:N] = accumulator[PRODUCT_WIDTH-1:N] + multiplicand; // Add
                    2'b10: accumulator[PRODUCT_WIDTH-1:N] = accumulator[PRODUCT_WIDTH-1:N] - multiplicand; // Subtract
                    default: ; // No Operation
                endcase
                accumulator = {accumulator[PRODUCT_WIDTH-1], accumulator[PRODUCT_WIDTH:1]}; // Arithmetic Shift Right
                multiplier = {accumulator[0], multiplier[N-1:1]}; // Shift Multiplier
                counter = counter - 1; // Decrement Counter
                
                // Step 6: Iteration Control
                if (counter == 0) begin
                    state <= DONE;
                end
            end
            
            DONE: begin
                // Step 7: Completion and Output
                product <= accumulator[PRODUCT_WIDTH-1:0];
                ready <= 1;
                // Step 8: Ready for New Operation
                if (!start) begin
                    state <= IDLE;
                end
            end
        endcase
    end
end

endmodule