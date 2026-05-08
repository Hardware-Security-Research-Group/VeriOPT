module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

    // Step 1: Define State Parameters
    parameter A = 3'b000; // State A
    parameter B = 3'b001; // State B
    parameter C = 3'b010; // State C
    parameter D = 3'b011; // State D
    parameter E = 3'b100; // State E
    parameter F = 3'b101; // State F

    // Step 2: Declare State and Output Registers
    reg [2:0] current_state; // Register to hold the current state

    // Step 3: State Transition Logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Step 5: Reset Logic - Go to initial state A
            current_state <= A;
        end else begin
            // State transitions based on input w
            case (current_state)
                A: current_state <= (w == 0) ? B : A; // Ensure transition is correct
                B: current_state <= (w == 0) ? C : D; // Ensure transition is correct
                C: current_state <= (w == 0) ? E : D; // Ensure transition is correct
                D: current_state <= (w == 0) ? F : A; // Ensure transition is correct
                E: current_state <= (w == 0) ? E : D; // Ensure transition is correct
                F: current_state <= (w == 0) ? C : D; // Ensure transition is correct
                default: current_state <= A; // Default state
            endcase
        end
    end

    // Step 4: Output Logic
    always @(*) begin
        // Ensure output logic is correct for states
        case (current_state)
            E: z = 1; // z is 1 in state E
            F: z = 1; // z is 1 in state F
            default: z = 0; // z is 0 in all other states
        endcase
    end

endmodule