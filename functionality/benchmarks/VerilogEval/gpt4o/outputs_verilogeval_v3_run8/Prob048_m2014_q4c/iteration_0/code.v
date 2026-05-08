module TopModule (
    input  clk,  // Clock input
    input  d,    // Data input
    input  r,    // Reset input
    output reg q // Output
);

    // Step 1: Declare the module with input and output ports
    // Already done in the module definition above.

    // Step 2: Declare the register to store the flip-flop output
    // The output 'q' is declared as a register in the module's port list.

    // Step 3: Implement the D Flip-Flop Logic
    always @(posedge clk) begin
        // Check for the reset condition
        if (r) begin
            // If reset is high, set output 'q' to 0
            q <= 1'b0;
        end else begin
            // If reset is low, set output 'q' to input 'd'
            q <= d;
        end
    end

    // Step 4: Output assignment
    // The output 'q' is directly assigned from the register 'q'
    // This is implicitly handled by the nature of the 'output reg' declaration.

endmodule