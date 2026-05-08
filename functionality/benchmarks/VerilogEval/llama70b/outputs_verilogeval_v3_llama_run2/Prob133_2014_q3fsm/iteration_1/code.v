// Step 1: Define the module and its ports
module TopModule(
    input clk, 
    input reset, 
    input s, 
    input w, 
    output reg z
);

// Step 2: Define the finite state machine (FSM) states
parameter A = 1'b0;
parameter B = 1'b1;

// Step 3: Implement the state transition logic
reg state;
reg [1:0] counter;
reg flag;

// Step 4: Implement the output logic for state B
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 5: Implement the reset logic
        state <= A; // Reset state to A
        counter <= 2'd0; // Reset counter to 0
        flag <= 1'b0; // Reset flag to 0
        z <= 1'b0; // Reset output z to 0
    end else begin
        // Step 3: Implement the state transition logic
        if (state == A) begin
            if (s) begin
                // Transition from A to B when s = 1
                state <= B;
                counter <= 2'd0; // Reset counter to 0
                flag <= 1'b0; // Reset flag to 0
            end else begin
                // Remain in state A when s = 0
                state <= A;
            end
        end else if (state == B) begin
            // Step 4: Implement the output logic for state B
            if (counter == 2'd0) begin
                // First clock cycle in state B
                if (w) begin
                    flag <= 1'b1; // Set flag to 1 if w = 1
                end
                counter <= 2'd1; // Increment counter to 1
            end else if (counter == 2'd1) begin
                // Second clock cycle in state B
                if (w) begin
                    flag <= flag + 1'b1; // Increment flag if w = 1
                end
                counter <= 2'd2; // Increment counter to 2
            end else if (counter == 2'd2) begin
                // Third clock cycle in state B
                if (w) begin
                    flag <= flag + 1'b1; // Increment flag if w = 1
                end
                if (flag == 2'b10) begin
                    // Set output z to 1 if flag is 2
                    z <= 1'b1;
                end else begin
                    // Set output z to 0 if flag is not 2
                    z <= 1'b0;
                end
                state <= B; // Remain in state B
                counter <= 2'd0; // Reset counter to 0
                flag <= 1'b0; // Reset flag to 0
            end
        end
    end
end

endmodule