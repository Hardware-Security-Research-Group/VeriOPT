module TopModule (
    input wire in,
    input wire [1:0] state,
    output reg [1:0] next_state,
    output reg out
);

// Step 2: State Encoding
parameter A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11;

// Step 3: Combinational Logic for State Transition
always @(*) begin
    case (state)
        A: begin
            // For state A, determine next_state based on input
            if (in == 0)
                next_state = A;
            else
                next_state = B;
        end
        B: begin
            // For state B, determine next_state based on input
            if (in == 0)
                next_state = C;
            else
                next_state = B;
        end
        C: begin
            // For state C, determine next_state based on input
            if (in == 0)
                next_state = A;
            else
                next_state = D;
        end
        D: begin
            // For state D, determine next_state based on input
            if (in == 0)
                next_state = C;
            else
                next_state = B;
        end
        default: begin
            // Default case to handle unexpected states
            next_state = A;
        end
    endcase
end

// Step 4: Combinational Logic for Output
always @(*) begin
    case (state)
        A, B, C: out = 0; // For states A, B, and C, output is 0
        D: out = 1;       // For state D, output is 1
        default: out = 0; // Default case to handle unexpected states
    endcase
end

endmodule