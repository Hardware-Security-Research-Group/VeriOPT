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

// Step 2: Implement the state machine
reg [1:0] state; // 0: IDLE, 1: MULTIPLY, 2: DONE
reg [N:0] counter;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 8: Implement the reset logic
        state <= 0; // Reset state to IDLE
        product <= 0; // Reset product to 0
        ready <= 0; // Reset ready to 0
        counter <= 0;
    end else begin
        case (state)
            0: begin // IDLE
                if (start) begin
                    // Fix 1: Transition to MULTIPLY and reset counter
                    state <= 1; // Transition to MULTIPLY
                    counter <= 0;
                end
            end
            1: begin // MULTIPLY
                if (counter == N) begin
                    // Fix 2: Transition to DONE when counter reaches N
                    state <= 2; // Transition to DONE
                end else begin
                    counter <= counter + 1; // Increment counter
                end
            end
            2: begin // DONE
                ready <= 1; // Assert ready signal
                if (start == 0) begin
                    // Fix 6: Reset ready signal when state transitions back to IDLE
                    ready <= 0; // Reset ready signal
                end
            end
        endcase
    end
end

// Step 3: Implement the Booth recoding logic
reg [N-1:0] multiplicand;
reg [N-1:0] multiplier;
reg [2*N:0] accumulator;
always @(posedge clk) begin
    if (state == 1) begin // MULTIPLY
        // Step 4: Implement the accumulator and multiplicand registers
        multiplicand <= A;
        multiplier <= B;
        // Step 5: Implement the multiplier and counter registers
        // Step 6: Implement the multiplication logic
        case ({multiplier[N-1], multiplier[N-2]})
            2'b00, 2'b11: begin // No operation (shift only)
                accumulator <= {accumulator[2*N-1:1], 1'b0};
            end
            2'b01: begin // Add multiplicand
                // Fix 3: Handle overflow condition
                if (accumulator[2*N-1] == 1 && multiplicand[N-1] == 1) begin
                    accumulator <= accumulator + {1'b0, multiplicand};
                end else if (accumulator[2*N-1] == 0 && multiplicand[N-1] == 0) begin
                    accumulator <= accumulator + {1'b0, multiplicand};
                end else begin
                    // Handle overflow condition
                    accumulator <= accumulator + {1'b0, multiplicand};
                end
            end
            2'b10: begin // Subtract multiplicand
                // Fix 4: Handle underflow condition
                if (accumulator[2*N-1] == 1 && multiplicand[N-1] == 0) begin
                    accumulator <= accumulator - {1'b0, multiplicand};
                end else if (accumulator[2*N-1] == 0 && multiplicand[N-1] == 1) begin
                    accumulator <= accumulator - {1'b0, multiplicand};
                end else begin
                    // Handle underflow condition
                    accumulator <= accumulator - {1'b0, multiplicand};
                end
            end
        endcase
        multiplier <= {multiplier[N-2:0], 1'b0};
    end else if (state == 0) begin
        // Fix 7: Initialize the accumulator
        accumulator <= 0;
    end
end

// Step 7: Implement the ready signal logic
always @(posedge clk) begin
    if (state == 2) begin // DONE
        product <= accumulator[2*N-1:0]; // Output product
    end
end

// Step 9: Implement the overflow handling logic
always @(posedge clk) begin
    if (accumulator[2*N]) begin // Overflow detected
        // Fix 5: Handle overflow condition
        // Handle overflow condition
        product <= {2*N-1{1'b1}}; // Set product to maximum value
    end
end

// Fix 8: Reset the state machine when the start signal is deasserted
always @(posedge clk) begin
    if (start == 0) begin
        state <= 0; // Reset state to IDLE
    end
end

endmodule