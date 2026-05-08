// Step 1: Define the module interface
module TopModule(
    input  clk,
    input  reset,
    input  w,
    output reg z
);

// Step 2: Define the states and state machine
parameter A = 3'b000; // Define state A
parameter B = 3'b001; // Define state B
parameter C = 3'b010; // Define state C
parameter D = 3'b011; // Define state D
parameter E = 3'b100; // Define state E
parameter F = 3'b101; // Define state F

// Step 3: Implement the state machine logic
reg [2:0] current_state; // Define the current state
reg [2:0] next_state; // Define the next state
// Fix: Initialize current_state and next_state to A to avoid unknown values
initial begin
    // Initialize current_state and next_state to A
    current_state = A;
    next_state = A;
end
always @(posedge clk or negedge reset) begin
    // Step 4: Implement the reset logic
    if (~reset) begin
        // Reset the state machine to the initial state A
        current_state <= A;
        // Reset next_state to A
        next_state <= A;
    end else begin
        // Update the current state
        current_state <= next_state;
    end
end

// Step 5: Determine the next state and output z based on the current state and input w
always @(*) begin
    case (current_state)
        A: begin
            // If w is 0, go to state B; otherwise, stay in state A
            if (w == 1'b0) begin
                next_state <= B;
            end else begin
                next_state <= A;
            end
        end
        B: begin
            // If w is 0, go to state C; otherwise, go to state D
            if (w == 1'b0) begin
                next_state <= C;
            end else begin
                next_state <= D;
            end
        end
        C: begin
            // If w is 0, go to state E; otherwise, go to state D
            if (w == 1'b0) begin
                next_state <= E;
            end else begin
                next_state <= D;
            end
        end
        D: begin
            // If w is 0, go to state F; otherwise, go to state A
            if (w == 1'b0) begin
                next_state <= F;
            end else begin
                next_state <= A;
            end
        end
        E: begin
            // If w is 1, stay in state E; otherwise, go to state D
            if (w == 1'b1) begin
                next_state <= E;
            end else begin
                next_state <= D;
            end
        end
        F: begin
            // If w is 0, go to state C; otherwise, go to state D
            if (w == 1'b0) begin
                next_state <= C;
            end else begin
                next_state <= D;
            end
        end
        // Fix: Added a default case to handle any unexpected state values
        default: next_state <= A; // If an unexpected state occurs, reset to state A
    endcase
end

// Step 6: Implement the output logic
always @(posedge clk) begin
    // Fix: Moved the output logic to a posedge clk block to ensure it only updates on clock edges
    case (current_state)
        A: z <= 1'b0; // Output 0 in state A
        B: z <= 1'b0; // Output 0 in state B
        C: z <= 1'b0; // Output 0 in state C
        D: z <= 1'b0; // Output 0 in state D
        E: z <= 1'b1; // Output 1 in state E
        F: z <= 1'b1; // Output 1 in state F
        // Fix: Added a default case to handle any unexpected state values
        default: z <= 1'b0; // If an unexpected state occurs, output 0
    endcase
end

endmodule