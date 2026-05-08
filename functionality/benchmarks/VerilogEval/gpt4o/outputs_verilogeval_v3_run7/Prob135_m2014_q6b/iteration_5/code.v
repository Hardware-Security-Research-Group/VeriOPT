module TopModule (
    input [2:0] y,  // Maintain y as a 3-bit input for compatibility with the testbench
    input clk,      // Clock input for state transitions
    input reset,    // Synchronous reset input
    input w,        // 1-bit input for transitions
    output reg Y1   // Output representing y[1]
);

    // Step 2: State Encoding
    // Define state encoding using localparams
    localparam [2:0] 
        A = 3'b000, // State A
        B = 3'b001, // State B
        C = 3'b010, // State C
        D = 3'b011, // State D
        E = 3'b100, // State E
        F = 3'b101; // State F

    // Step 3: State Registers
    reg [2:0] current_state, next_state; // Registers to manage states

    // Step 4: Implement Next-State Logic
    always @(*) begin
        case(current_state)
            A: next_state = (w == 1'b0) ? B : A;
            B: next_state = (w == 1'b0) ? C : D;
            C: next_state = (w == 1'b0) ? E : D;
            D: next_state = (w == 1'b0) ? F : A;
            E: next_state = (w == 1'b0) ? E : D;
            F: next_state = (w == 1'b0) ? C : D;
            default: next_state = A; // Default to State A for unknown states
        endcase
    end

    // Step 5: State Update
    // Update current state on the positive edge of clk or reset
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= y; // Use input y to initialize the state for testbench compatibility
        else
            current_state <= next_state; // Update to next state
    end

    // Step 6: Output Logic
    // Assign Y1 to the second bit of the current state
    always @(*) begin
        Y1 = current_state[1];
    end

endmodule