module TopModule (
    input clk,   // Clock signal
    input d,     // Data input
    input r,     // Synchronous reset input
    output reg q // Output of the D flip-flop
);

// Step 2: Register Declaration
// Declare the register q to hold the output state of the D flip-flop
// This is done implicitly by declaring q as an output reg

// Step 3: Always Block for Sequential Logic
always @(posedge clk) begin
    // Substep 3a: Check if the reset (r) is active
    if (r) begin
        // If reset is active, set the output q to 0
        q <= 1'b0;
    end else begin
        // Substep 3b: If reset is not active, assign the value of d to q
        q <= d;
    end
end

endmodule