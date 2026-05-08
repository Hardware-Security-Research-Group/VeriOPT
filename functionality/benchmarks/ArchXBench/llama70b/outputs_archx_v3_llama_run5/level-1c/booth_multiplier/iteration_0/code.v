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
    end else begin
        case (state)
            2'b00: begin // IDLE
                // Wait for start signal
                if (start) begin
                    // Load operands
                    multiplicand <= A;
                    multiplier <= B;
                    // Transition to MULTIPLY state
                    state <= 2'b01;
                end
            end
            2'b01: begin // MULTIPLY
                // Execute Booth algorithm iterations
                if (counter == N) begin
                    // Transition to DONE state
                    state <= 2'b10;
                end
            end
            2'b10: begin // DONE
                // Assert ready signal
                ready <= 1'b1;
                // Transition to IDLE state
                state <= 2'b00;
            end
        endcase
    end
end

// Step 4: Implement Booth's Multiplication Algorithm
always @(posedge clk) begin
    if (state == 2'b01) begin // MULTIPLY
        // Examine pairs of multiplier bits (including an implicit bit-1 = 0)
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
    end
end

// Step 5: Update Accumulator and Counter
always @(posedge clk) begin
    if (state == 2'b01) begin // MULTIPLY
        // Update accumulator
        if (counter == N) begin
            // Final result
            product <= accumulator[2*N-1:0];
        end
    end
end

// Step 6: Handle Overflow and Edge Cases
always @(posedge clk) begin
    if (state == 2'b01) begin // MULTIPLY
        // Handle overflow conditions
        if (accumulator[2*N] == 1'b1) begin
            // Overflow occurred
            product <= {1'b1, {2*N-1{1'b1}}};
        end
    end
end

// Step 7: Implement Reset Behavior
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset internal registers
        accumulator <= 0;
        multiplicand <= 0;
        multiplier <= 0;
        counter <= 0;
        ready <= 1'b0;
        product <= 0;
    end
end

// Step 8: Implement Output Logic
always @(posedge clk) begin
    if (state == 2'b10) begin // DONE
        // Assign final product value to output
        product <= accumulator[2*N-1:0];
    end
end

// Step 9: Test and Verify the Design
// (No implementation required for this step)

endmodule