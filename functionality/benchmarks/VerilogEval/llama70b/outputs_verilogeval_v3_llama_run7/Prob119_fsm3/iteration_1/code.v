// Step 1: Define the module and ports
module TopModule(
    input  clk,
    input  areset,
    input  in,
    output reg out
);

// Step 2: Define the states and state transition table
parameter A = 2'd0, B = 2'd1, C = 2'd2, D = 2'd3;
reg [1:0] state; // Current state

// Step 3: Define the output logic
// Output out is 0 for states A, B, and C, and 1 for state D
// Fix: Moved the output logic to a separate always block
always @(posedge clk) begin
    // Step 3: Define the output logic
    // Fix: Use non-blocking assignment for output
    case (state)
        A, B, C: out <= 1'b0;
        D: out <= 1'b1;
        default: out <= 1'b0;
    endcase
end

// Step 4: Implement the state machine
// Fix: Added explicit reset for state and out
always @(posedge clk or negedge areset) begin
    // Step 4: Implement the state machine
    if (!areset) begin
        // Asynchronous reset to state A
        // Fix: Reset out to 0 on asynchronous reset
        state <= A;
        out <= 0;
    end else begin
        // Update the current state based on the state transition table and input in
        case (state)
            A: if (in == 1'b0) state <= A; else state <= B;
            B: if (in == 1'b0) state <= C; else state <= B;
            C: if (in == 1'b0) state <= A; else state <= D;
            D: if (in == 1'b0) state <= C; else state <= B;
            default: state <= A;
        endcase
    end
end

// Step 5: Assign the output (already done in step 3)

endmodule