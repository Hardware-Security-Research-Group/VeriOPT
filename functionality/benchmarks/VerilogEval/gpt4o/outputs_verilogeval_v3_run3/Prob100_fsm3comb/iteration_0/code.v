module TopModule (
    input wire in,
    input wire [1:0] state,
    output reg [1:0] next_state,
    output reg out
);

// Step 2: Define State Encoding
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 3: Combinational Logic for Next State Transition
always @(*) begin
    case (state)
        A: begin
            // For state A
            // If in == 0, next_state = A
            // If in == 1, next_state = B
            if (in == 1'b0) begin
                next_state = A;
            end else begin
                next_state = B;
            end
        end

        B: begin
            // For state B
            // If in == 0, next_state = C
            // If in == 1, next_state = B
            if (in == 1'b0) begin
                next_state = C;
            end else begin
                next_state = B;
            end
        end

        C: begin
            // For state C
            // If in == 0, next_state = A
            // If in == 1, next_state = D
            if (in == 1'b0) begin
                next_state = A;
            end else begin
                next_state = D;
            end
        end

        D: begin
            // For state D
            // If in == 0, next_state = C
            // If in == 1, next_state = B
            if (in == 1'b0) begin
                next_state = C;
            end else begin
                next_state = B;
            end
        end

        default: begin
            next_state = A; // Default case for safe state transition
        end
    endcase
end

// Step 4: Combinational Logic for Output
always @(*) begin
    case (state)
        A, B, C: out = 1'b0; // For states A, B, and C, out = 0
        D: out = 1'b1;       // For state D, out = 1
        default: out = 1'b0; // Default case to handle unexpected states
    endcase
end

endmodule