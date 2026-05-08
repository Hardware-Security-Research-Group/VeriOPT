module TopModule(
    input clk,
    input areset,
    input x,
    output reg z
);

// Step 2: Declare State Parameters (One-Hot Encoding)
parameter STATE_A = 2'b01;
parameter STATE_B = 2'b10;

// Step 3: Declare State Register
reg [1:0] state;

// Step 4: Always Block for State Transitions and Output Logic
always @(posedge clk or posedge areset) begin
    // Step 5: Asynchronous Reset Logic
    if (areset) begin
        state <= STATE_A; // Reset to initial state STATE_A
        z <= 1'b0;        // Output is 0 in state A when reset
    end else begin
        // Step 6: State Transition Logic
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
                state <= STATE_A; // Default to STATE_A
                z <= 1'b0;        // Default output
            end
        endcase
    end
end

endmodule