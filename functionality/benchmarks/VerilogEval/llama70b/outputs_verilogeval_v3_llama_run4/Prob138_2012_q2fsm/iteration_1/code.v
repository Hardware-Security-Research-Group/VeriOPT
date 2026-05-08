// Step 1: Define the module and its ports
module TopModule(
    input clk, 
    input reset, 
    input w, 
    output z
);

// Step 2: Define the states and their encodings
// Step 2a: Assign binary codes to each state in the state machine
parameter A = 3'b000; // State A
parameter B = 3'b001; // State B
parameter C = 3'b010; // State C
parameter D = 3'b011; // State D
parameter E = 3'b100; // State E
parameter F = 3'b101; // State F

// Step 3: Implement the state table
// Step 3a: Create an always block for the state table
reg [2:0] current_state; // Current state
reg [2:0] next_state; // Next state

always @(posedge clk or posedge reset) // Step 3b: Make the always block sensitive to the positive edge of the clock and the reset signal
begin
    if (reset) // Step 3c: Reset the current state to A
    begin
        next_state <= A; // Fix 1: Update next_state instead of current_state
    end
    else
    begin
        case (current_state) // Step 3d: Use a case statement to implement the state table
            A:
            begin
                if (w)
                begin
                    next_state = B; // Transition from A to B
                end
                else
                begin
                    next_state = A; // Stay in A
                end
            end
            B:
            begin
                if (w)
                begin
                    next_state = C; // Transition from B to C
                end
                else
                begin
                    next_state = D; // Transition from B to D
                end
            end
            C:
            begin
                if (w)
                begin
                    next_state = E; // Transition from C to E
                end
                else
                begin
                    next_state = D; // Transition from C to D
                end
            end
            D:
            begin
                if (w)
                begin
                    next_state = F; // Transition from D to F
                end
                else
                begin
                    next_state = A; // Transition from D to A
                end
            end
            E:
            begin
                if (w)
                begin
                    next_state = E; // Stay in E
                end
                else
                begin
                    next_state = D; // Transition from E to D
                end
            end
            F:
            begin
                if (w)
                begin
                    next_state = C; // Transition from F to C
                end
                else
                begin
                    next_state = D; // Transition from F to D
                end
            end
            default:
            begin
                next_state = A; // Default to state A
            end
        endcase
    end
end

// Step 4: Implement the state flip-flops
// Step 4a: Create an always block for the state flip-flops
always @(posedge clk or posedge reset) // Step 4b: Make the always block sensitive to the positive edge of the clock and the reset signal
begin
    if (reset) // Step 4c: Reset the current state to A
    begin
        current_state <= A; // Fix 2: Update current_state in a separate always block
    end
    else
    begin
        current_state <= next_state; // Step 4d: Update the current state
    end
end

// Step 5: Implement the output logic
// Step 5a: Set z to 1 when the current state is E or F
// Step 5b: Use a continuous assignment statement to describe the output z
assign z = (current_state == E) || (current_state == F); // Output z is 1 when the current state is E or F

endmodule