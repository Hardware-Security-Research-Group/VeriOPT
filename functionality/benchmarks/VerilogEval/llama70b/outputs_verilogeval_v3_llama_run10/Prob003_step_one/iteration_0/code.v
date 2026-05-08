// Step 1: Declare the module
module TopModule(
    // The module should have no input ports.
    // The module should have one output port named 'one' of width 1 bit.
    output reg one
);

// Step 2: Assign output value
// Assign the output port 'one' a constant value of 1 (logic high).
always @(*) begin
    one = 1'b1; // Drive the output port 'one' to logic high (1)
end

endmodule