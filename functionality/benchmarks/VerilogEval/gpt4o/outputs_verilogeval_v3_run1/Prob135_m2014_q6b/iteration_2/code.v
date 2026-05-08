module TopModule (
    input [2:0] y,  // 3-bit input to represent the initial state
    input w,        // Input signal for state transition
    input clk,      // Clock signal for state transitions
    input rst_n,    // Active low reset signal
    output reg Y1   // Output signal representing y[1]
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

    // Step 3: Implement Initialization Logic
    // Fix: Add a reset signal to initialize the state
    always @(negedge rst_n or posedge clk) begin
        if (!rst_n)
            state <= A;  // Initialize state to A on reset
        else begin
            // Step 3: Implement Next-State Logic
            case (state)
                A: state <= (w == 0) ? B : A; // Transition from A
                B: state <= (w == 0) ? C : D; // Transition from B
                C: state <= (w == 0) ? E : D; // Transition from C
                D: state <= (w == 0) ? F : A; // Transition from D
                E: state <= (w == 0) ? E : D; // Transition from E
                F: state <= (w == 0) ? C : D; // Transition from F
                default: state <= A;          // Default state
            endcase
        end
    end

    // Step 4: Assign Output
    always @(state) begin
        Y1 <= state[1]; // Output is the second bit of the state register
    end

endmodule