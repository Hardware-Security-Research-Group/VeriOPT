module TopModule (
    input wire clk,          // Clock input
    input wire areset,       // Asynchronous reset input (active high)
    input wire [7:0] d,      // 8-bit data input
    output reg [7:0] q       // 8-bit data output
);

// Step 1: Module Declaration and Interface Setup
// - The module is declared with the specified input and output ports.
// - Inputs: clk, areset, d (8 bits)
// - Output: q (8 bits)

// Step 2: Parameter and Register Declaration
// - Declare an 8-bit register 'q' to store the output values.
// - No additional parameters are needed for this simple design.

// Step 3: D Flip-Flop Implementation
// - Use an always block triggered on the positive edge of 'clk'
//   or the positive edge of 'areset'.
always @(posedge clk or posedge areset) begin
    // Step 4: Asynchronous Reset Handling
    // - Check if 'areset' is high.
    if (areset) begin
        // - If 'areset' is high, reset 'q' to 0.
        q <= 8'b0;
    end else begin
        // - Otherwise, assign the value of 'd' to 'q' at each positive edge of 'clk'.
        q <= d;
    end
end

// Step 5: Output Assignment
// - The register 'q' is directly assigned to the output port 'q'.
// - This is implicitly done by the always block above.

endmodule