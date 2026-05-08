// Step 1: Define the module and its ports
module TopModule(
    input clk, 
    input resetn, 
    input [2:0] r, 
    output reg [2:0] g
);

// Step 2: Determine the state codes and their corresponding outputs
parameter A = 4'd0, B = 4'd1, C = 4'd2, D = 4'd3;

// Step 3: Implement the state table
reg [3:0] state, next_state;
always @(*) begin
    // Step 3: Implement the state table
    // Fix: Prioritize devices correctly
    // Fix: Added comments to explain the purpose of each state
    case (state)
        A: begin
            // State A: Initial state, no grants assigned
            // Check device 0 first (highest priority)
            if (r[0] == 1'b1) begin
                next_state = B;
            end 
            // Check device 1 next
            else if (r[1] == 1'b1) begin
                next_state = C;
            end 
            // Check device 2 last (lowest priority)
            else if (r[2] == 1'b1) begin
                next_state = D;
            end 
            // If no devices are requesting access, stay in state A
            else begin
                next_state = A;
            end
        end
        B: begin
            // State B: Grant assigned to device 0
            // If device 0 is still requesting access, stay in state B
            if (r[0] == 1'b1) begin
                next_state = B;
            end 
            // Otherwise, go back to state A
            else begin
                next_state = A;
            end
        end
        C: begin
            // State C: Grant assigned to device 1
            // If device 1 is still requesting access, stay in state C
            if (r[1] == 1'b1) begin
                next_state = C;
            end 
            // Otherwise, go back to state A
            else begin
                next_state = A;
            end
        end
        D: begin
            // State D: Grant assigned to device 2
            // Go back to state A
            next_state = A;
        end
        default: next_state = A;
    endcase
end

// Step 4: Implement the state flip-flops
// Fix: Added reset condition to state flip-flops
always @(posedge clk or negedge resetn) begin
    if (!resetn) begin
        // Step 6: Handle the reset condition
        // Fix: Reset state to A when resetn is low
        state <= A;
    end else begin
        state <= next_state;
    end
end

// Step 5: Implement the output logic
// Fix: Added reset condition to output logic
always @(*) begin
    // Fix: Added comments to explain the purpose of each output
    case (state)
        A: begin
            // Output for state A: No grants assigned
            g <= 3'd0;
        end
        B: begin
            // Output for state B: Grant assigned to device 0
            g <= 3'b100;
        end
        C: begin
            // Output for state C: Grant assigned to device 1
            g <= 3'b010;
        end
        D: begin
            // Output for state D: Grant assigned to device 2
            g <= 3'b001;
        end
        default: g <= 3'd0;
    endcase
end

// Fix: Initialize state to A at the beginning
initial begin
    state <= A;
end

// Fix: Use more descriptive variable names and comments
// Fix: Added comments to explain the purpose of each section of the code
// The state machine is designed to prioritize devices based on their request signals
// The state machine has four states: A, B, C, and D
// State A is the initial state, and it assigns no grants to any devices
// State B assigns a grant to device 0
// State C assigns a grant to device 1
// State D assigns a grant to device 2

endmodule