// Step 1: Define the Module and Ports
module TopModule(
    input clk, 
    input areset, 
    input x, 
    output reg z
);

// Step 2: Determine the States and Encoding
// Define the states of the Mealy finite-state machine
parameter A = 2'b01; // State A
parameter B = 2'b10; // State B

// Step 3: Define the State Register and Reset Logic
// Define the state register
reg [1:0] state; // State register
// Implement the reset logic to reset the state register to state A
// Fix 1: Make the reset signal asynchronous
always @(posedge clk or negedge areset) 
begin
    // Step 3: Implement reset logic
    if (!areset) // Asynchronous reset
    begin
        state <= A; // Reset to state A
        z <= 1'b0; // Reset output z to 0
    end
    else
    begin
        // Step 4: Implement state transition logic
        // Fix 2: Update the state transition logic to correctly update the state register
        case (state)
            A: 
                // If current state is A and x is 1, transition to state B
                if (x) 
                begin
                    state <= B;
                    z <= 1'b1; // Output z = 1
                end
                else
                begin
                    // If current state is A and x is 0, stay in state A
                    state <= A;
                    z <= 1'b0; // Output z = 0
                end
            B: 
                // If current state is B and x is 1, stay in state B
                if (x) 
                begin
                    state <= B;
                    z <= 1'b0; // Output z = 0
                end
                else
                begin
                    // If current state is B and x is 0, stay in state B
                    state <= B;
                    z <= 1'b1; // Output z = 1
                end
        endcase
    end
end

endmodule