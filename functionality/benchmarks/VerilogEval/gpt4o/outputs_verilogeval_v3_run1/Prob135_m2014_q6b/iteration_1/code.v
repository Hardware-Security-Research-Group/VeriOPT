module TopModule (
    input [2:0] y,  // 3-bit input to represent the state
    input w,        // Input signal for state transition
    output Y1       // Output signal representing y[1]
);

    // Step 2: Define Parameters for State Codes
    parameter A = 3'b000;  // State A
    parameter B = 3'b001;  // State B
    parameter C = 3'b010;  // State C
    parameter D = 3'b011;  // State D
    parameter E = 3'b100;  // State E
    parameter F = 3'b101;  // State F

    // Register to hold the current state
    reg [2:0] state;

    // Fix: Initialize state using the input `y`
    initial begin
        state = y; // Initialize state with input y
    end

    // Step 3: Implement Next-State Logic
    // Fix: Ensure the always block is sensitive to the correct signals
    always @(posedge w or posedge y) begin
        case (state)
            A: state = (w == 0) ? B : A; // Transition from A
            B: state = (w == 0) ? C : D; // Transition from B
            C: state = (w == 0) ? E : D; // Transition from C
            D: state = (w == 0) ? F : A; // Transition from D
            E: state = (w == 0) ? E : D; // Transition from E
            F: state = (w == 0) ? C : D; // Transition from F
            default: state = A;          // Default state
        endcase
    end

    // Step 4: Assign Output
    assign Y1 = state[1]; // Output is the second bit of the state register

endmodule