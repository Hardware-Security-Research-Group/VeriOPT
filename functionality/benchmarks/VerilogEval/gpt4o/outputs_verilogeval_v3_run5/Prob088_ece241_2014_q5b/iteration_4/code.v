module TopModule(
    input clk,
    input areset,
    input x,
    output reg z
);

// State Parameters (One-Hot Encoding)
parameter STATE_A = 2'b01;
parameter STATE_B = 2'b10;

// State Register
reg [1:0] state;

// Always Block for State Transitions and Output Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Fix: Ensure Correct Asynchronous Reset Logic
        state <= STATE_A; // Reset to initial state STATE_A
        z <= 1'b0;        // Output is 0 in state A when reset
    end else begin
        // Fix: Ensure Correct State Transition and Output Logic
        case (state)
            STATE_A: begin
                if (x) begin
                    state <= STATE_B; // Transition to STATE_B
                    z <= 1'b1;        // Output is 1 in state A when x=1
                end else begin
                    state <= STATE_A; // Remain in STATE_A
                    z <= 1'b0;        // Output is 0 in state A when x=0
                end
            end
            STATE_B: begin
                if (x) begin
                    state <= STATE_B; // Remain in STATE_B
                    z <= 1'b0;        // Output is 0 in state B when x=1
                end else begin
                    state <= STATE_B; // Remain in STATE_B
                    z <= 1'b1;        // Output is 1 in state B when x=0
                end
            end
            default: begin
                // Fix: Default Case to Handle Undefined States
                state <= STATE_A; // Default to STATE_A
                z <= 1'b0;        // Default output
            end
        endcase
    end
end

endmodule