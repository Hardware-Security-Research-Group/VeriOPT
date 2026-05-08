// Step 1: Define Module
module TopModule (
    input a,      // input port a
    input b,      // input port b
    output out    // output port out
);

// Step 2: Implement NOR Logic
// The NOR gate outputs 1 only when both inputs a and b are 0.
// This can be implemented using the Verilog logical operators.
assign out = ~(a | b);

endmodule