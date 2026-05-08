module TopModule (
    input  wire clk,    // Clock input
    input  wire reset,  // Synchronous active-high reset input
    input  wire in,     // Input signal
    output wire out     // Output signal
);

// Step 2: State Declaration
parameter STATE_B = 1'b0;  // Define parameter for state B
parameter STATE_A = 1'b1;  // Define parameter for state A

reg state;  // Register to hold the current state

// Step 3: State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // Synchronous reset logic: set state to STATE_B
        state <= STATE_B;
    end else begin
        // State transitions based on current state and input
        case (state)
            STATE_B: begin
                if (in == 1'b0)
                    state <= STATE_A;  // Transition from B to A
                else
                    state <= STATE_B;  // Remain in B
            end
            STATE_A: begin
                if (in == 1'b0)
                    state <= STATE_B;  // Transition from A to B
                else
                    state <= STATE_A;  // Remain in A
            end
        endcase
    end
end

// Step 4: Output Logic
assign out = (state == STATE_B) ? 1'b1 : 1'b0;  // Output logic based on current state

endmodule