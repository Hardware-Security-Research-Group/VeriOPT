// Step 1: Declare the module
module TopModule (
    input in,
    input [1:0] state,
    output [1:0] next_state,
    output out
);

// Step 2: Define the state encoding
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 3: Implement the state transition logic
// Use a case statement to determine the next state based on the current state and input
always @(*) begin
    // Step 3a: For each state, check the input in and determine the next state according to the state transition table
    case (state)
        A: begin
            if (!in) begin
                // State A, in = 0, next state = A
                next_state = A;
            end else begin
                // State A, in = 1, next state = B
                next_state = B;
            end
        end
        B: begin
            if (!in) begin
                // State B, in = 0, next state = C
                next_state = C;
            end else begin
                // State B, in = 1, next state = B
                next_state = B;
            end
        end
        C: begin
            if (!in) begin
                // State C, in = 0, next state = A
                next_state = A;
            end else begin
                // State C, in = 1, next state = D
                next_state = D;
            end
        end
        D: begin
            if (!in) begin
                // State D, in = 0, next state = C
                next_state = C;
            end else begin
                // State D, in = 1, next state = B
                next_state = B;
            end
        end
        default: begin
            next_state = A;
        end
    endcase
end

// Step 4: Implement the output logic
// Use a case statement to determine the output based on the current state
always @(*) begin
    // Step 4a: For each state, determine the output according to the state transition table
    case (state)
        A: begin
            // State A, output = 0
            out = 1'b0;
        end
        B: begin
            // State B, output = 0
            out = 1'b0;
        end
        C: begin
            // State C, output = 0
            out = 1'b0;
        end
        D: begin
            // State D, output = 1
            out = 1'b1;
        end
        default: begin
            out = 1'b0;
        end
    endcase
end

endmodule