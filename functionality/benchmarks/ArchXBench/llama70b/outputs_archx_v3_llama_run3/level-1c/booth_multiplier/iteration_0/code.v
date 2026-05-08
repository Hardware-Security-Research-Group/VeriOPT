// Step 1: Define the module and its parameters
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
parameter PRODUCT_WIDTH = 2*N;
parameter COUNTER_WIDTH = $clog2(N+1);

// Internal registers
reg [2*N-1:0] accumulator;
reg [N-1:0] multiplicand;
reg [N-1:0] multiplier;
reg [COUNTER_WIDTH-1:0] counter;
reg [1:0] state; // 0: IDLE, 1: MULTIPLY, 2: DONE

// Step 2: Implement the state machine
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the state machine to IDLE
        state <= 0;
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
                    state <= 1;
                end
            end
            2: begin
                // DONE state: Assert ready signal and output result
                state <= 0; // Transition back to IDLE state
            end
        endcase
    end
end

// Step 3: Implement the Booth multiplication algorithm
always @(posedge clk) begin
    if (state == 1) begin
        // Booth recoding logic
        if (multiplier[N-1] == 0 && multiplier[N-2] == 0) begin
            // No operation (shift only)
            accumulator <= {accumulator[2*N-2:0], 1'b0};
        end else if (multiplier[N-1] == 0 && multiplier[N-2] == 1) begin
            // Add multiplicand
            accumulator <= accumulator + {multiplicand, {N{1'b0}}};
        end else if (multiplier[N-1] == 1 && multiplier[N-2] == 0) begin
            // Subtract multiplicand
            accumulator <= accumulator - {multiplicand, {N{1'b0}}};
        end else begin
            // No operation (shift only)
            accumulator <= {accumulator[2*N-2:0], 1'b0};
        end
        // Update counter and multiplier
        counter <= counter + 1;
        multiplier <= {multiplier[N-2:0], 1'b0};
    end
end

// Step 4: Implement the arithmetic operations
always @(posedge clk) begin
    // Handle overflow conditions and sign extension
    if (state == 1) begin
        if (accumulator[2*N-1] == 1) begin
            // Negative result, sign extend
            product <= {1'b1, accumulator[2*N-2:0]};
        end else begin
            // Positive result, no sign extension
            product <= accumulator;
        end
    end
end

// Step 5: Implement the control logic
always @(posedge clk) begin
    if (state == 2) begin
        // Assert ready signal when multiplication is complete
        ready <= 1'b1;
    end else begin
        ready <= 1'b0;
    end
end

// Step 6: Implement the output logic
always @(posedge clk) begin
    // Output result when ready
    if (ready) begin
        product <= accumulator;
    end
end

// Step 7: Implement the reset logic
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

// Step 8: Implement the timing behavior
always @(posedge clk) begin
    // Ensure multiplication requires N+1 clock cycles for N-bit multiplication
    if (state == 1 && counter == N) begin
        state <= 2; // Transition to DONE state
    end
end

endmodule