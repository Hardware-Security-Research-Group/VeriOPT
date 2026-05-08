module TopModule(
    input wire in,          // Input signal
    input wire [1:0] state, // Current state input
    output reg [1:0] next_state, // Next state output
    output reg out          // Output signal
);

// Step 2: Define State Encoding
// Define parameters for state encoding
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 3 & 4: Implement Combinational Logic for State Transition and Output
// Always block to compute next_state and output based on current state and input
always @(*) begin
    case (state)
        A: begin
            // A: Next state logic based on input
            if (in == 1'b0) 
                next_state = A; // A -> A
            else 
                next_state = B; // A -> B
            out = 1'b0; // Output for state A
        end
        B: begin
            // B: Next state logic based on input
            if (in == 1'b0) 
                next_state = C; // B -> C
            else 
                next_state = B; // B -> B
            out = 1'b0; // Output for state B
        end
        C: begin
            // C: Next state logic based on input
            if (in == 1'b0) 
                next_state = A; // C -> A
            else 
                next_state = D; // C -> D
            out = 1'b0; // Output for state C
        end
        D: begin
            // D: Next state logic based on input
            if (in == 1'b0) 
                next_state = C; // D -> C
            else 
                next_state = B; // D -> B
            out = 1'b1; // Output for state D
        end
        default: begin
            // Default case to handle undefined states
            next_state = A;
            out = 1'b0;
        end
    endcase
end

endmodule