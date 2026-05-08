module TopModule (
    input clk,         // Step 1: Declare input port for clock signal
    input [7:0] d,     // Step 1: Declare 8-bit input port for data
    output reg [7:0] q // Step 1: Declare 8-bit output register for output data
);

    // Step 2: Declare the register 'q'
    // Note: The register 'q' is already declared in the output port above

    // Step 3: Implement the always block
    always @(posedge clk) begin
        q <= d; // On the positive edge of clk, assign the input 'd' to 'q'
    end

endmodule