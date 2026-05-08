// Step 1: Declare the module TopModule with the specified ports
module TopModule(
    input  in1,  // Input port 1
    input  in2,  // Input port 2
    output out   // Output port
);

// Step 2: Define the logic for the 2-input NOR gate
// The output of a NOR gate is 1 only if both inputs are 0. Otherwise, the output is 0.

// Step 3: Implement the NOR gate logic in Verilog
// Using a continuous assignment statement to assign the result of the NOR operation to the output out
// Step 4: Verify the correctness of the implementation (this step is implicit in the design)
assign out = ~(in1 | in2);  // Implementing the NOR gate logic: out = NOT (in1 OR in2)

endmodule