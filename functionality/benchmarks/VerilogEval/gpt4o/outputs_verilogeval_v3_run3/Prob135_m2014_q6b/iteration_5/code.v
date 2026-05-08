module TopModule (
    input clk,      // Clock signal for proper synchronization
    input rst_n,    // Reset signal for initializing the FSM
    input w,        // 1-bit input for state transition
    output reg Y1   // Output which is the second bit of the current state
);

    // State encoding using parameters
    parameter A = 3'b000;
    parameter B = 3'b001;
    parameter C = 3'b010;
    parameter D = 3'b011;
    parameter E = 3'b100;
    parameter F = 3'b101;

    // Register to hold the current state
    reg [2:0] current_state;

    // State transition logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= A;  // Reset to initial state A
        else begin
            case (current_state)
                A: current_state <= (w == 0) ? B : A;  // Transition logic for state A
                B: current_state <= (w == 0) ? C : D;  // Transition logic for state B
                C: current_state <= (w == 0) ? E : D;  // Transition logic for state C
                D: current_state <= (w == 0) ? F : A;  // Transition logic for state D
                E: current_state <= (w == 0) ? E : D;  // Transition logic for state E
                F: current_state <= (w == 0) ? C : D;  // Transition logic for state F
                default: current_state <= A;           // Default state
            endcase
        end
    end

    // Output logic: Y1 is derived from the second bit of the current state
    always @(*) begin
        Y1 = current_state[1];  // Assign Y1 based on current_state
    end

endmodule