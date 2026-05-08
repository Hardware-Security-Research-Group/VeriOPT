// Define the module and its parameters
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

// Internal registers
reg [2*N-1:0] accumulator;
reg [N-1:0] multiplicand;
reg [N-1:0] multiplier;
reg [N-1:0] counter;
reg [1:0] state; // 0: IDLE, 1: MULTIPLY, 2: DONE

// Step 1: Implement the state machine
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the state machine to IDLE
        state <= 0;
        accumulator <= 0;
        multiplicand <= 0;
        multiplier <= 0;
        counter <= 0;
        ready <= 0;
        product <= 0;
    end else begin
        case (state)
            0: begin
                // IDLE state: Wait for start signal
                if (start) begin
                    // Load operands and initialize counter
                    multiplicand <= A;
                    multiplier <= B;
                    counter <= 0;
                    state <= 1; // Transition to MULTIPLY state
                end
            end
            1: begin
                // MULTIPLY state: Execute Booth algorithm iterations
                if (counter == N) begin
                    // Multiplication complete, transition to DONE state
                    state <= 2;
                end else begin
                    // Continue multiplication
                    // Step 2: Implement Booth recoding logic
                    if (multiplier[N-1] == 0 && multiplier[N-2] == 0) begin
                        // No operation (shift only)
                        accumulator <= {accumulator[2*N-2:0], 1'b0};
                    end else if (multiplier[N-1] == 0 && multiplier[N-2] == 1) begin
                        // Add multiplicand
                        // Step 3: Handle sign extension
                        if (A[N-1] == 1) begin
                            // Negative multiplicand, sign extend
                            accumulator <= accumulator + {{N{1'b1}}, A};
                        end else begin
                            // Positive multiplicand, no sign extension
                            accumulator <= accumulator + {A, {N{1'b0}}};
                        end
                    end else if (multiplier[N-1] == 1 && multiplier[N-2] == 0) begin
                        // Subtract multiplicand
                        // Step 3: Handle sign extension
                        if (A[N-1] == 1) begin
                            // Negative multiplicand, sign extend
                            accumulator <= accumulator - {{N{1'b1}}, A};
                        end else begin
                            // Positive multiplicand, no sign extension
                            accumulator <= accumulator - {A, {N{1'b0}}};
                        end
                    end else begin
                        // No operation (shift only)
                        accumulator <= {accumulator[2*N-2:0], 1'b0};
                    end
                    // Step 4: Update counter and multiplier
                    counter <= counter + 1;
                    multiplier <= {multiplier[N-2:0], 1'b0};
                end
            end
            2: begin
                // DONE state: Assert ready signal and output result
                ready <= 1;
                product <= accumulator;
                state <= 0; // Transition back to IDLE state
            end
        endcase
    end
end

// Step 5: Implement the reset logic
always @(posedge rst) begin
    // Clear all internal registers and reset state machine to IDLE
    accumulator <= 0;
    multiplicand <= 0;
    multiplier <= 0;
    counter <= 0;
    state <= 0;
    ready <= 0;
    product <= 0;
end

// Step 6: Implement the timing behavior
always @(posedge clk) begin
    // Ensure multiplication requires N+1 clock cycles for N-bit multiplication
    if (state == 1 && counter == N) begin
        state <= 2; // Transition to DONE state
    end
end

endmodule