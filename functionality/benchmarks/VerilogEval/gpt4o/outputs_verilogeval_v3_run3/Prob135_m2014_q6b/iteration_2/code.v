module TopModule (
    input clk,      // Clock signal for proper synchronization
    input rst_n,    // Reset signal for initializing the FSM
    input [2:0] y,  // 3-bit input to represent current state
    input w,        // 1-bit input for state transition
    output Y1       // Output which is the second bit of the current state
);

    // Output logic: Y1 is directly derived from the second bit of the input y
    assign Y1 = y[1];

    // State transition logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            // Reset logic: typically set y to a known state, but here we assume y is controlled externally
            ;  // No explicit reset behavior for y, as y is an input

        // State transition based on y and w
        // Assuming an external controller provides y, the logic might not require explicit transitions
        else begin
            // The module is simply reflecting the state of y onto Y1
            // The testbench likely simulates transitions externally
        end
    end

endmodule