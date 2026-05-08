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
reg signed [N-1:0] multiplicand;
reg signed [N-1:0] multiplier;
reg [COUNTER_WIDTH-1:0] counter;
reg [1:0] state;

// FSM States
localparam IDLE = 2'b00,
           MULTIPLY = 2'b01,
           DONE = 2'b10;

// State Machine and Booth Algorithm
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: Reset Logic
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
                // Fix: Loading Operands
                if (start) begin
                    multiplicand <= A;
                    multiplier <= B;
                    accumulator <= {{N{A[N-1]}}, A, 1'b0}; // Fix: Correctly initialize with sign extension and LSB 0
                    counter <= N;
                    state <= MULTIPLY;
                    ready <= 0;
                end
            end
            
            MULTIPLY: begin
                // Fix: Booth Algorithm Execution
                case ({multiplier[0], accumulator[0]}) // Check correct bits for Booth encoding
                    2'b01: accumulator[PRODUCT_WIDTH-1:N] = accumulator[PRODUCT_WIDTH-1:N] + multiplicand; // Add
                    2'b10: accumulator[PRODUCT_WIDTH-1:N] = accumulator[PRODUCT_WIDTH-1:N] - multiplicand; // Subtract
                    default: ; // No Operation
                endcase
                accumulator = {accumulator[PRODUCT_WIDTH], accumulator[PRODUCT_WIDTH:1]}; // Fix: Arithmetic Shift Right
                multiplier = {accumulator[0], multiplier[N-1:1]}; // Fix: Shift multiplier along with accumulator
                counter = counter - 1; // Decrement Counter
                
                // Iteration Control
                if (counter == 0) begin
                    state <= DONE;
                end
            end
            
            DONE: begin
                // Fix: Completion and Output
                product <= accumulator[PRODUCT_WIDTH-1:0]; // Ensure correct output assignment
                ready <= 1;
                // Ready for New Operation
                if (!start) begin
                    state <= IDLE;
                end
            end
        endcase
    end
end

endmodule