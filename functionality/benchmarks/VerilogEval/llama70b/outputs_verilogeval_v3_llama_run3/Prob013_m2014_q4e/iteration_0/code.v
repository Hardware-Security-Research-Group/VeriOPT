// Step 1: Define the module interface
module TopModule(
    input in1,  // Input port in1
    input in2,  // Input port in2
    output out  // Output port out
);

// Step 2: Determine the logic function
// The module should implement a 2-input NOR gate
// The output of a NOR gate is 1 only if both inputs are 0

// Step 3: Write the Verilog code to implement the 2-input NOR gate
// This can be done using a simple logical expression
// Step 4: Assign the output of the NOR gate to the output port out
assign out = ~(in1 | in2);  // Implement the 2-input NOR gate logic and assign the output

endmodule