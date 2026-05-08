// Step 1: Define the module and its interface
module TopModule(
    input  a,  // input port a
    input  b,  // input port b
    output out  // output port out
);

// Step 2: Determine the logic for the NOR gate
// The NOR gate should produce an output of 1 only when both inputs a and b are 0
// The output should be 0 when either a or b (or both) is 1

// Step 3: Write the Verilog code for the NOR gate
// Use the assign statement to define the output out in terms of the inputs a and b
// Use the logical operators to implement the NOR gate logic
assign out = ~(a | b);  // NOR gate logic: out = 1 when both a and b are 0

// Step 4: Combine the code into a single module
// This is the complete module definition for the NOR gate

endmodule