// Step 1: Define the module interface
module TopModule(
    input [2:0] y,  // input y (3 bits)
    input w,        // input w (1 bit)
    output Y1       // output Y1 (1 bit)
);

// Step 2: Determine the state encoding
// Assign state codes to each state: A = 000, B = 001, C = 010, D = 011, E = 100, F = 101

// Step 3: Implement the next-state logic for y[1]
// Identify the conditions for y[1] to be 1 or 0 based on the current state and input w
// Implement the logic for y[1] using the state codes and input w
reg Y1_reg;  // Register to hold the next-state value of Y1

// Step 4: Write the Verilog code for the next-state logic
always @(y or w) begin  // Always block to implement the next-state logic
    // Use case statement to implement the logic based on the current state
    case (y)
        3'b000: // State A
            // If w is 0, stay in state A, so Y1 is 0
            // If w is 1, stay in state A, so Y1 is 0
            Y1_reg = 0;
        3'b001: // State B
            // If w is 0, go to state C, so Y1 is 0
            // If w is 1, go to state D, so Y1 is 1
            Y1_reg = w;
        3'b010: // State C
            // If w is 0, go to state E, so Y1 is 1
            // If w is 1, go to state D, so Y1 is 1
            Y1_reg = 1;
        3'b011: // State D
            // If w is 0, go to state F, so Y1 is 1
            // If w is 1, go to state A, so Y1 is 0
            Y1_reg = ~w;
        3'b100: // State E
            // If w is 0, stay in state E, so Y1 is 1
            // If w is 1, go to state D, so Y1 is 1
            Y1_reg = 1;
        3'b101: // State F
            // If w is 0, go to state C, so Y1 is 0
            // If w is 1, go to state D, so Y1 is 1
            Y1_reg = w;
        default: // Default state
            Y1_reg = 0;  // Default value for Y1
    endcase
end

// Step 5: Assign the output Y1
// Assign the output Y1 to Y1_reg
assign Y1 = Y1_reg;  // Continuous assignment to output Y1

endmodule