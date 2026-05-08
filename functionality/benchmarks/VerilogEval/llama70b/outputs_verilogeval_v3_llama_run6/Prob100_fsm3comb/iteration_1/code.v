module TopModule(
    input in,
    input [1:0] state,
    output reg [1:0] next_state,  // Fix: Changed to reg to allow procedural assignment
    output reg out  // Fix: Changed to reg to allow procedural assignment
);

// Step 1: Define the parameters for the state encoding
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 2: Determine the state transition logic
// Use a case statement to implement the state transition logic
always @(*) begin
    // Step 3: Determine the output logic
    // Use a case statement to implement the output logic
    case (state)
        A: begin
            // Step 4: Implement the combinational logic for state A
            if (!in) begin
                next_state = A;  // Assign next state based on current state and input
                out = 1'b0;  // Assign output based on current state
            end else begin
                next_state = B;  // Assign next state based on current state and input
                out = 1'b0;  // Assign output based on current state
            end
        end
        B: begin
            // Step 4: Implement the combinational logic for state B
            if (!in) begin
                next_state = C;  // Assign next state based on current state and input
                out = 1'b0;  // Assign output based on current state
            end else begin
                next_state = B;  // Assign next state based on current state and input
                out = 1'b0;  // Assign output based on current state
            end
        end
        C: begin
            // Step 4: Implement the combinational logic for state C
            if (!in) begin
                next_state = A;  // Assign next state based on current state and input
                out = 1'b0;  // Assign output based on current state
            end else begin
                next_state = D;  // Assign next state based on current state and input
                out = 1'b0;  // Assign output based on current state
            end
        end
        D: begin
            // Step 4: Implement the combinational logic for state D
            if (!in) begin
                next_state = C;  // Assign next state based on current state and input
                out = 1'b1;  // Assign output based on current state
            end else begin
                next_state = B;  // Assign next state based on current state and input
                out = 1'b1;  // Assign output based on current state
            end
        end
    endcase
end

endmodule