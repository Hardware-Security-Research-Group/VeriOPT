module TopModule(
    input clk,
    input reset,
    input in,
    output reg out
);

// Step 1: Define the states and their corresponding output values
parameter A = 1'b0; // State A has an output value of 0
parameter B = 1'b1; // State B has an output value of 1

// Step 2: Define the state register and its update logic
reg current_state; // 1-bit register to store the current state (A or B)

// Step 3: Implement the state register and its update logic
always @(posedge clk or posedge reset) begin
    // Step 3: Reset the state register to state B when the reset signal is high
    if (reset) begin
        current_state <= B; // Reset to state B
    end else begin
        // Step 5: Implement the state transition logic
        case (current_state)
            A: begin
                // Transition from state A to state B when input is 0
                if (!in) begin
                    current_state <= B;
                end else begin
                    // Transition from state A to state A when input is 1
                    current_state <= A;
                end
            end
            B: begin
                // Transition from state B to state A when input is 0
                if (!in) begin
                    current_state <= A;
                end else begin
                    // Transition from state B to state B when input is 1
                    current_state <= B;
                end
            end
        endcase
    end
end

// Step 4: Implement the output logic
always @(*) begin
    // Step 4: Use a simple assignment statement to assign the output value based on the current state
    case (current_state)
        A: out = 1'b0; // State A has an output value of 0
        B: out = 1'b1; // State B has an output value of 1
    endcase
end

endmodule