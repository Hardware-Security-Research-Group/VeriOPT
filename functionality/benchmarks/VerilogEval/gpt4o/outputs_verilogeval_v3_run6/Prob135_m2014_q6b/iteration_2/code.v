module TopModule (
    input [2:0] y,  // Input y (3 bits) representing the current state
    input w,        // Input w for state transitions
    output Y1       // Output Y1 which is the second bit of the state
);

    // Parameters for state encoding
    parameter A = 3'b000;
    parameter B = 3'b001;
    parameter C = 3'b010;
    parameter D = 3'b011;
    parameter E = 3'b100;
    parameter F = 3'b101;

    reg [2:0] next_state; // Register to hold the next state

    // Output assignment: Y1 is the second bit of the current state
    // Fix: Directly using input y to determine the output Y1
    assign Y1 = y[1];

    // Fix: Combinational logic for next-state logic based on current input y and input w
    always @(*) begin
        case (y)
            A: begin
                if (w) next_state = A;
                else next_state = B;
            end
            B: begin
                if (w) next_state = D;
                else next_state = C;
            end
            C: begin
                if (w) next_state = D;
                else next_state = E;
            end
            D: begin
                if (w) next_state = A;
                else next_state = F;
            end
            E: begin
                if (w) next_state = D;
                else next_state = E;
            end
            F: begin
                if (w) next_state = D;
                else next_state = C;
            end
            default: next_state = A;  // Default to state A for safety
        endcase
    end

endmodule