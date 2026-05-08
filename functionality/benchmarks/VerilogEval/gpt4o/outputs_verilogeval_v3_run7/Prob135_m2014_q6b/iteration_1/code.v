module TopModule (
    input clk,      // Clock input for state transitions
    input reset,    // Synchronous reset input
    input [2:0] y,  // 3-bit input for state encoding
    input w,        // 1-bit input for transitions
    output reg Y1   // Output representing y[1]
);

    // Step 2: State Encoding
    // Define state encoding using localparams
    localparam [2:0] 
        A = 3'b000,
        B = 3'b001,
        C = 3'b010,
        D = 3'b011,
        E = 3'b100,
        F = 3'b101;

    // Step 3: State Registers
    // Internal state register to hold the current state
    reg [2:0] current_state, next_state;

    // Step 4: Implement Next-State Logic
    always @(*) begin
        case(current_state)
            A: next_state = (w == 1'b0) ? B : A;
            B: next_state = (w == 1'b0) ? C : D;
            C: next_state = (w == 1'b0) ? E : D;
            D: next_state = (w == 1'b0) ? F : A;
            E: next_state = (w == 1'b0) ? E : D;
            F: next_state = (w == 1'b0) ? C : D;
            default: next_state = A;
        endcase
    end

    // Step 5: State Update
    // Added clock and reset logic to manage state transitions
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= A; // Reset to State A
        else
            current_state <= next_state;
    end

    // Step 6: Output Logic
    // Output Y1 is the second bit of the current state
    always @(*) begin
        Y1 = current_state[1];
    end

endmodule