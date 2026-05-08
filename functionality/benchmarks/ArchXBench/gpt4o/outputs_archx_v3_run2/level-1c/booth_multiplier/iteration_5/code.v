`timescale 1ns/1ns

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

// Internal Registers and Signals
reg signed [PRODUCT_WIDTH:0] accumulator; // Extended accumulator
reg signed [N-1:0] multiplicand;          // Copy of input A
reg signed [N-1:0] multiplier;            // Copy of input B
reg [COUNTER_WIDTH-1:0] counter;          // Iteration counter
reg [1:0] state;                          // FSM state
reg start_latched;                        // Latch for start signal

// FSM States
localparam IDLE = 2'b00;
localparam MULTIPLY = 2'b01;
localparam DONE = 2'b10;

// Latch the start signal
always @(posedge clk or posedge rst) begin
    if (rst) begin
        start_latched <= 0;
    end else begin
        start_latched <= start;
    end
end

// Initialize and FSM logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset all registers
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
                // Wait for latched start signal to load operands
                if (start_latched) begin
                    multiplicand <= A;             // Load multiplicand
                    multiplier <= B;               // Load multiplier
                    accumulator <= 0;              // Clear accumulator
                    counter <= N;                  // Initialize counter
                    ready <= 0;                    // Clear ready signal
                    state <= MULTIPLY;             // Transition to MULTIPLY state
                    $display("Entering MULTIPLY state with A=%d, B=%d", A, B); // Debugging output
                end
            end
            
            MULTIPLY: begin
                // Booth's Algorithm Execution
                case ({multiplier[0], accumulator[0]})
                    2'b01: accumulator[PRODUCT_WIDTH-1:N] <= accumulator[PRODUCT_WIDTH-1:N] + multiplicand; // Add
                    2'b10: accumulator[PRODUCT_WIDTH-1:N] <= accumulator[PRODUCT_WIDTH-1:N] - multiplicand; // Subtract
                    default: ; // No operation
                endcase

                // Arithmetic right shift with sign extension
                accumulator <= {accumulator[PRODUCT_WIDTH], accumulator[PRODUCT_WIDTH:1]};
                multiplier <= {accumulator[0], multiplier[N-1:1]}; // Shift multiplier with sign extension

                // Decrement counter
                counter <= counter - 1;
                $display("Acc=%d, Multiplier=%d, Counter=%d", accumulator, multiplier, counter); // Debugging output

                // Check if done
                if (counter == 0) begin
                    state <= DONE; // Transition to DONE state
                end
            end

            DONE: begin
                product <= accumulator[PRODUCT_WIDTH-1:0]; // Output the result
                ready <= 1;                                // Assert ready signal
                state <= IDLE;                             // Return to IDLE state for next operation
            end

            default: state <= IDLE;
        endcase
    end
end

endmodule