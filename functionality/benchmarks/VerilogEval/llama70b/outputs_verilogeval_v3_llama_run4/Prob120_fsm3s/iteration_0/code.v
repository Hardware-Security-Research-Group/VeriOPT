module TopModule(
    input clk,
    input reset,
    input in,
    output reg out
);

// Step 1: Define the states and their corresponding binary representations
parameter A = 2'b00; // State A
parameter B = 2'b01; // State B
parameter C = 2'b10; // State C
parameter D = 2'b11; // State D

// Step 2: Determine the next state logic
// Define the next state logic based on the state transition table
// If current state is A and input is 0, next state is A
// If current state is A and input is 1, next state is B
// If current state is B and input is 0, next state is C
// If current state is B and input is 1, next state is B
// If current state is C and input is 0, next state is A
// If current state is C and input is 1, next state is D
// If current state is D and input is 0, next state is C
// If current state is D and input is 1, next state is B

// Step 3: Determine the output logic
// Define the output logic based on the current state
// Output is 0 for states A, B, C
// Output is 1 for state D

// Step 4: Implement the state register and next state logic
reg [1:0] state; // Define a 2-bit register to store the current state
always @(posedge clk) begin
    // Step 4a: Reset the state register to state A on reset
    if (reset) begin
        state <= A; // Reset the state register to state A
    end else begin
        // Step 4b: Determine the next state based on the current state and input
        case (state)
            A: begin
                // If input is 0, stay in state A
                // If input is 1, move to state B
                if (in == 0) begin
                    state <= A; // Stay in state A
                end else begin
                    state <= B; // Move to state B
                end
            end
            B: begin
                // If input is 0, move to state C
                // If input is 1, stay in state B
                if (in == 0) begin
                    state <= C; // Move to state C
                end else begin
                    state <= B; // Stay in state B
                end
            end
            C: begin
                // If input is 0, move to state A
                // If input is 1, move to state D
                if (in == 0) begin
                    state <= A; // Move to state A
                end else begin
                    state <= D; // Move to state D
                end
            end
            D: begin
                // If input is 0, move to state C
                // If input is 1, move to state B
                if (in == 0) begin
                    state <= C; // Move to state C
                end else begin
                    state <= B; // Move to state B
                end
            end
        endcase
    end
end

// Step 5: Implement the output logic
// Define the output logic based on the current state
always @(state) begin
    // Step 5a: Determine the output based on the current state
    case (state)
        A, B, C: begin
            out <= 1'b0; // Output is 0 for states A, B, C
        end
        D: begin
            out <= 1'b1; // Output is 1 for state D
        end
    endcase
end

// Step 6: Combine the state register, next state logic, and output logic
// No additional code is needed as the always blocks are already defined

endmodule