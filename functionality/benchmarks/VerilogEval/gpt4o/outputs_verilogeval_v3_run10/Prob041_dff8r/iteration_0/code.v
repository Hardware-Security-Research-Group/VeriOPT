module TopModule (
    input clk,
    input reset,
    input [7:0] d,
    output reg [7:0] q
);

// Register to store the output of the D flip-flops
// Step 1: q is already declared as an 8-bit register in the output port

// Step 2: Declare the module TopModule with the specified input and output ports
// This has been done in the module declaration above

// Step 3: D Flip-Flops with Synchronous Reset
// Implement 8 D flip-flops with a synchronous reset

// Step 4: Always block sensitive to the positive edge of clk
always @(posedge clk) begin
    // Check the reset signal
    if (reset) begin
        // If reset is high, set q to zero
        q <= 8'b0;
    end else begin
        // Otherwise, set q to the value of d
        q <= d;
    end
end

// Step 5: End the module
// The module ends with the 'endmodule' keyword below

endmodule