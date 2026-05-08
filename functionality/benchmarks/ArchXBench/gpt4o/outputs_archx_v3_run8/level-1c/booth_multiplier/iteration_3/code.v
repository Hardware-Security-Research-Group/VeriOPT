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
    parameter COUNTER_WIDTH = $clog2(N+1);

    // Internal Registers and Signals
    reg signed [PRODUCT_WIDTH:0] accumulator; // Extended accumulator for partial results
    reg signed [N-1:0] multiplicand;          // Copy of input A
    reg signed [N:0] multiplier;              // Copy of input B with an extra bit for Booth's algorithm
    reg [COUNTER_WIDTH-1:0] counter;          // Iteration counter
    reg [1:0] state;                          // FSM state

    // State Definitions
    localparam IDLE = 2'b00;
    localparam MULTIPLY = 2'b01;
    localparam DONE = 2'b10;

    // State Machine
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Synchronous Reset: Clear all registers and set initial state
            accumulator <= 'd0;
            multiplicand <= 'd0;
            multiplier <= 'd0;
            counter <= 'd0;
            state <= IDLE;
            product <= 'd0;
            ready <= 1'b0;
        end else begin
            case (state)
                IDLE: begin
                    // Wait for 'start' signal
                    if (start) begin
                        // Load operands into multiplicand and multiplier
                        multiplicand <= A;
                        
                        // Fix: Initialize multiplier with B and an implicit 0 bit
                        multiplier <= {B, 1'b0}; 
                        
                        accumulator <= 'd0; // Ensure accumulator is reset

                        counter <= N;
                        state <= MULTIPLY;
                        ready <= 1'b0;
                    end
                end
                
                MULTIPLY: begin
                    // Booth's algorithm: Check pairs of multiplier bits
                    // Fix: Correct Booth encoding logic
                    case ({multiplier[1:0]})
                        2'b01: accumulator = accumulator + {multiplicand, {N{1'b0}}}; // Add multiplicand
                        2'b10: accumulator = accumulator - {multiplicand, {N{1'b0}}}; // Subtract multiplicand
                        default: /* No operation */ ;
                    endcase
                    
                    // Fix: Arithmetic right shift with sign extension
                    accumulator = {accumulator[PRODUCT_WIDTH], accumulator[PRODUCT_WIDTH:1]};
                    multiplier = {accumulator[0], multiplier[N:1]}; // Shift multiplier

                    // Decrement counter and check if done
                    counter <= counter - 1;
                    if (counter == 0) begin
                        state <= DONE;
                    end
                end

                DONE: begin
                    // Assert 'ready' signal and output result
                    // Fix: Extract the final result from accumulator
                    product <= accumulator[2*N-1:0]; 
                    ready <= 1'b1;
                    if (start == 1'b0) begin
                        state <= IDLE;
                    end
                end

            endcase
        end
    end

endmodule