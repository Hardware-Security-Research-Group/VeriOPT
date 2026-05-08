// Step 1: Define the Module and Parameters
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

// Step 2: Initialize Internal Registers and Signals
reg signed [2*N:0] accumulator; // Extended accumulator (A + Q + Q-1)
reg signed [N-1:0] multiplicand; // Copy of input A
reg signed [N-1:0] multiplier; // Copy of input B
reg [$clog2(N+1)-1:0] counter; // Iteration counter
reg [1:0] state; // FSM state (IDLE, MULTIPLY, DONE)

// Step 3: Implement the Finite State Machine (FSM)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset state to IDLE
        state <= 2'b00;
        // Fix: Initialize accumulator to 0
        accumulator <= 0;
        multiplicand <= 0;
        multiplier <= 0;
        counter <= 0;
        ready <= 1'b0;
        product <= 0;
    end else begin
        case (state)
            2'b00: begin // IDLE
                // Wait for start signal
                if (start) begin
                    // Load operands
                    multiplicand <= A;
                    multiplier <= B;
                    // Fix: Initialize accumulator to 0
                    accumulator <= 0;
                    counter <= 0;
                    // Transition to MULTIPLY state
                    state <= 2'b01;
                end
            end
            2'b01: begin // MULTIPLY
                // Execute Booth algorithm iterations
                if (counter == N) begin
                    // Transition to DONE state
                    state <= 2'b10;
                end else begin
                    // Fix: Handle multiplier bits correctly
                    case ({multiplier[N-1], multiplier[N-2]})
                        2'b00, 2'b11: begin // No operation (shift only)
                            // Shift accumulator
                            accumulator <= {accumulator[2*N-1], accumulator[2*N-1:1]};
                        end
                        2'b01: begin // Add multiplicand
                            // Add multiplicand to accumulator
                            accumulator <= accumulator + {1'b0, multiplicand};
                        end
                        2'b10: begin // Subtract multiplicand
                            // Subtract multiplicand from accumulator
                            accumulator <= accumulator - {1'b0, multiplicand};
                        end
                    endcase
                    // Increment counter
                    counter <= counter + 1'b1;
                    // Fix: Shift multiplier correctly
                    multiplier <= {multiplier[N-2:0], 1'b0};
                end
            end
            2'b10: begin // DONE
                // Assert ready signal
                ready <= 1'b1;
                // Fix: Calculate final product correctly
                if (accumulator[2*N] == 1'b1 && accumulator[2*N-1] == 1'b1) begin
                    // Product is negative
                    product <= -({1'b0, accumulator[2*N-1:0]});
                end else if (accumulator[2*N] == 1'b1 && accumulator[2*N-1] == 1'b0) begin
                    // Product is negative
                    product <= -({1'b0, accumulator[2*N-1:0]});
                end else if (accumulator[2*N] == 1'b0 && accumulator[2*N-1] == 1'b1) begin
                    // Product is negative
                    product <= -({1'b0, accumulator[2*N-1:0]});
                end else begin
                    // Product is positive
                    product <= accumulator[2*N-1:0];
                end
                // Fix: Handle overflow condition correctly
                if (accumulator[2*N] == 1'b1) begin
                    // Overflow occurred
                    product <= {(2*N){1'b1}};
                end
                // Transition to IDLE state
                state <= 2'b00;
            end
        endcase
    end
end

endmodule