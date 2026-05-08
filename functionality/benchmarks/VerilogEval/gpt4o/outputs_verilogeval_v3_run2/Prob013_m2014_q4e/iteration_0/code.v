// Step 1: Declare the module
module TopModule (
    input in1,  // Declare input port in1
    input in2,  // Declare input port in2
    output out  // Declare output port out
);

// Step 2: Implement the NOR Logic
// Implement NOR gate logic: out = ~(in1 | in2)
assign out = ~(in1 | in2);

endmodule