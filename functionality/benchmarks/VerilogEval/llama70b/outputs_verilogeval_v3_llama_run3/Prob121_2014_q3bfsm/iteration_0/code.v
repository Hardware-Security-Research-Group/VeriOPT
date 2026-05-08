// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input reset,
    input x,
    output reg z
);

// Step 2: Define the Finite-State Machine (FSM) States
reg [2:0] y; // Define the state register

// Step 3: Implement the State Transition Logic
// Create a case statement to handle the state transitions based on the current state y and the input x
always @(posedge clk) begin
    // Step 5: Implement the Reset Logic
    if (reset) begin
        // Reset the state register to 000 when reset is high
        y <= 3'd0;
    end else begin
        // Implement the state transitions according to the state-assigned table
        case (y)
            3'd0: begin
                // If x is 0, stay in state 000, otherwise go to state 001
                y <= x ? 3'd1 : 3'd0;
            end
            3'd1: begin
                // If x is 0, stay in state 001, otherwise go to state 100
                y <= x ? 3'd4 : 3'd1;
            end
            3'd2: begin
                // If x is 0, stay in state 010, otherwise go to state 001
                y <= x ? 3'd1 : 3'd2;
            end
            3'd3: begin
                // If x is 0, go to state 001, otherwise go to state 010
                y <= x ? 3'd2 : 3'd1;
            end
            3'd4: begin
                // If x is 0, go to state 011, otherwise stay in state 100
                y <= x ? 3'd4 : 3'd3;
            end
        endcase
    end
end

// Step 4: Implement the Output Logic
// Determine the output z based on the current state y
always @(*) begin
    case (y)
        3'd0, 3'd1, 3'd2: begin
            // Output z is 0 for states 000, 001, and 010
            z = 1'd0;
        end
        3'd3, 3'd4: begin
            // Output z is 1 for states 011 and 100
            z = 1'd1;
        end
    endcase
end

// Step 6: Implement the Sequential Logic
// Use a register to store the current state y
// Use a always block to update the state register on the positive edge of the clock clk

endmodule