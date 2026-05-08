// Step 1: Define the module interface
module TopModule(
    input in1,  // input port in1
    input in2,  // input port in2
    output out  // output port out
);

// Step 2: Implement the NOR gate logic
// The output out should be 1 only when both in1 and in2 are 0
// Otherwise, the output out should be 0

// Step 3: Write the Verilog code for the NOR gate
// Use the `assign` statement to assign the output out to the result of the NOR operation
// Use the `~` operator to invert the result of the OR operation between in1 and in2
assign out = ~(in1 | in2);  // Implementing the NOR gate logic using the ~ operator to invert the result of the OR operation

endmodule