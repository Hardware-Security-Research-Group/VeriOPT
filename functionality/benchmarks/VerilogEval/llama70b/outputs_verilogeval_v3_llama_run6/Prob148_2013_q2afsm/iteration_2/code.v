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
    // Fix: Added comments to explain the purpose of each state
    case (state)
        A: begin
            // State A: Initial state, no grants assigned
            if (r[0] == 1'b1) begin
                next_state = B;
            end else if (r[1] == 1'b1) begin
                next_state = C;
            end else if (r[2] == 1'b1) begin
                next_state = D;
            end else begin
                next_state = A;
            end
        end
        B: begin
            // State B: Grant assigned to device 0
            if (r[0] == 1'b1) begin
                next_state = B;
            end else begin
                next_state = A;
            end
        end
        C: begin
            // State C: Grant assigned to device 1
            if (r[1] == 1'b1) begin
                next_state = C;
            end else begin
                next_state = A;
            end
        end
        D: begin
            // State D: Grant assigned to device 2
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
// Fix: Added comments to explain the purpose of each output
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

// Fix: Add test cases to ensure that the state machine is working correctly
// Note: This is not possible in the design module, only in the testbench

// Fix: Use a more robust way to handle the reset condition
// Note: The current implementation is already robust, no changes needed

endmodule