// Step 1: Define the Module Interface
module TopModule(
    input in, 
    input [3:0] state, 
    output reg [3:0] next_state, 
    output reg out
);

// Step 2: Define the One-Hot State Encoding
// A = 4'b0001
// B = 4'b0010
// C = 4'b0100
// D = 4'b1000

// Step 3: Derive State Transition Logic
// Step 4: Derive Output Logic
// Step 5: Implement State Transition Logic
// Step 6: Implement Output Logic
// Step 7: Combine State Transition and Output Logic
always @(*) begin
    // Implement state transition logic and output logic
    case (state)
        // State A
        4'b0001: begin
            // Next state in=0, Next state in=1 | Output
            // A, B | 0
            if (!in) begin
                next_state = 4'b0001; // A
            end else begin
                next_state = 4'b0010; // B
            end
            out = 1'b0; // Output 0
        end

        // State B
        4'b0010: begin
            // Next state in=0, Next state in=1 | Output
            // C, B | 0
            if (!in) begin
                next_state = 4'b0100; // C
            end else begin
                next_state = 4'b0010; // B
            end
            out = 1'b0; // Output 0
        end

        // State C
        4'b0100: begin
            // Next state in=0, Next state in=1 | Output
            // A, D | 0
            if (!in) begin
                next_state = 4'b0001; // A
            end else begin
                next_state = 4'b1000; // D
            end
            out = 1'b0; // Output 0
        end

        // State D
        4'b1000: begin
            // Next state in=0, Next state in=1 | Output
            // C, B | 1
            if (!in) begin
                next_state = 4'b0100; // C
            end else begin
                next_state = 4'b0010; // B
            end
            out = 1'b1; // Output 1
        end

        default: begin
            next_state = 4'b0001; // Default state A
            out = 1'b0; // Default output 0
        end
    endcase
end

endmodule