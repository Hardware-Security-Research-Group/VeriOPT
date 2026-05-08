module TopModule(
    input wire in,
    input wire [3:0] state,
    output reg [3:0] next_state,
    output reg out
);

// State Encoding
localparam [3:0] A = 4'b0001, 
                 B = 4'b0010, 
                 C = 4'b0100, 
                 D = 4'b1000;

// Implementation Step 3: State Transition Logic
// This block determines the next state based on the current state and input
always @(*) begin
    case (state)
        A: begin
            // State A transitions
            if (in == 0)
                next_state = A; // A -> A
            else
                next_state = B; // A -> B
        end
        B: begin
            // State B transitions
            if (in == 0)
                next_state = C; // B -> C
            else
                next_state = B; // B -> B
        end
        C: begin
            // State C transitions
            if (in == 0)
                next_state = A; // C -> A
            else
                next_state = D; // C -> D
        end
        D: begin
            // State D transitions
            if (in == 0)
                next_state = C; // D -> C
            else
                next_state = B; // D -> B
        end
        default: begin
            // Default case to handle unexpected state values
            next_state = A;
        end
    endcase
end

// Implementation Step 4: Output Logic
// This block determines the output based on the current state
always @(*) begin
    case (state)
        A, B, C: out = 0; // States A, B, C: output is 0
        D: out = 1;       // State D: output is 1
        default: out = 0; // Default output
    endcase
end

endmodule