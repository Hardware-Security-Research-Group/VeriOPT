module TopModule(
    input clk,
    input reset,
    input x,
    output reg z
);

    // Step 1: Define the state register and next state logic
    // Define the state register y to store the current state of the FSM
    reg [2:0] y;
    
    // Step 2: Implement the next state logic
    // Implement the state transition logic based on the state-assigned table
    always @(posedge clk) begin
        // Step 3: Implement the synchronous reset
        // Reset the FSM to state 000 when the reset signal is high
        if (reset) begin
            y <= 3'd0;
        end else begin
            // Step 3: Implement the state transition logic
            // Determine the next state of the FSM based on the current state and input x
            case (y)
                3'd0: begin
                    // If the current state is 000, transition to state 000 if x is 0, otherwise transition to state 001
                    y <= (x == 1'd0) ? 3'd0 : 3'd1;
                end
                3'd1: begin
                    // If the current state is 001, transition to state 001 if x is 0, otherwise transition to state 100
                    y <= (x == 1'd0) ? 3'd1 : 3'd4;
                end
                3'd2: begin
                    // If the current state is 010, transition to state 010 if x is 0, otherwise transition to state 001
                    y <= (x == 1'd0) ? 3'd2 : 3'd1;
                end
                3'd3: begin
                    // If the current state is 011, transition to state 001 if x is 0, otherwise transition to state 010
                    y <= (x == 1'd0) ? 3'd1 : 3'd2;
                end
                3'd4: begin
                    // If the current state is 100, transition to state 011 if x is 0, otherwise transition to state 100
                    y <= (x == 1'd0) ? 3'd3 : 3'd4;
                end
                default: begin
                    // If the current state is not recognized, transition to state 000
                    y <= 3'd0;
                end
            endcase
        end
    end
    
    // Step 4: Implement the output logic
    // Determine the output z based on the current state of the FSM
    always @(*) begin
        // Use a case statement to determine the output z
        case (y)
            3'd0: begin
                // If the current state is 000, set the output z to 0
                z = 1'd0;
            end
            3'd1: begin
                // If the current state is 001, set the output z to 0
                z = 1'd0;
            end
            3'd2: begin
                // If the current state is 010, set the output z to 0
                z = 1'd0;
            end
            3'd3: begin
                // If the current state is 011, set the output z to 1
                z = 1'd1;
            end
            3'd4: begin
                // If the current state is 100, set the output z to 1
                z = 1'd1;
            end
            default: begin
                // If the current state is not recognized, set the output z to 0
                z = 1'd0;
            end
        endcase
    end

endmodule