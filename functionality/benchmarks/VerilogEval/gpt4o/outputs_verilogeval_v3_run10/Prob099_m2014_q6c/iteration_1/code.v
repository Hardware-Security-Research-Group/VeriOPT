module TopModule (
    input [5:0] y,  // 6-bit input representing the current state using one-hot encoding
    input w,        // Input signal for state transitions
    output reg Y2,  // Corrected output name to match the testbench
    output reg Y4   // Corrected output name to match the testbench
);

    // State Encoding using one-hot encoding
    parameter A = 6'b000001;
    parameter B = 6'b000010;
    parameter C = 6'b000100;
    parameter D = 6'b001000;
    parameter E = 6'b010000;
    parameter F = 6'b100000;

    // Declare registers for the next state
    reg [5:0] next_state;

    // State Transition Logic
    always @(*) begin
        case (y)
            A: next_state = (w) ? A : B;  // A transitions to A or B
            B: next_state = (w) ? D : C;  // B transitions to D or C
            C: next_state = (w) ? D : E;  // C transitions to D or E
            D: next_state = (w) ? A : F;  // D transitions to A or F
            E: next_state = (w) ? D : E;  // E transitions to D or stays in E
            F: next_state = (w) ? D : C;  // F transitions to D or C
            default: next_state = A;      // Default state is A
        endcase
    end

    // Output Logic
    always @(*) begin
        // Fix: Changed output names from Y1 to Y2 and Y3 to Y4
        // Derive logic for Y2 and Y4 based on the current state
        Y2 = y[1];  // Output Y2 corresponds to state B
        Y4 = y[3];  // Output Y4 corresponds to state D
    end

endmodule