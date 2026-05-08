module TopModule(
    input [99:0] a,  // input a (100 bits)
    input [99:0] b,  // input b (100 bits)
    input sel,       // select signal
    output [99:0] out // output out (100 bits)
);

// Step 1: Define the module interface (already done in the module declaration)

// Step 2: Determine the multiplexer logic
// We will use a conditional statement to select either input a or input b based on the value of sel

// Step 3: Write the Verilog code for the multiplexer
// We will use an if-else statement to select either a or b
always @(a, b, sel) begin
    // Step 4: Assign the selected input to the output
    if (~sel) begin  // When sel = 0
        out = a;     // out should be equal to a
    end else begin   // When sel = 1
        out = b;     // out should be equal to b
    end
end

endmodule