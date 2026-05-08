module TopModule(
    input in,
    input [1:0] state,
    output [1:0] next_state,
    output out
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
                next_state = A;
                out = 1'b0;
            end else begin
                next_state = B;
                out = 1'b0;
            end
        end
        B: begin
            // Step 4: Implement the combinational logic for state B
            if (!in) begin
                next_state = C;
                out = 1'b0;
            end else begin
                next_state = B;
                out = 1'b0;
            end
        end
        C: begin
            // Step 4: Implement the combinational logic for state C
            if (!in) begin
                next_state = A;
                out = 1'b0;
            end else begin
                next_state = D;
                out = 1'b0;
            end
        end
        D: begin
            // Step 4: Implement the combinational logic for state D
            if (!in) begin
                next_state = C;
                out = 1'b1;
            end else begin
                next_state = B;
                out = 1'b1;
            end
        end
    endcase
end

endmodule