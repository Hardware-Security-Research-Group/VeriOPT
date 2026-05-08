// Step 1: Module Declaration
module TopModule (
    input in1,  // Declare input port in1
    input in2,  // Declare input port in2
    output out  // Declare output port out
);

// Step 2: Logic Implementation
// Implement the NOR gate logic
// NOR gate logic: out = ~(in1 | in2)
assign out = ~(in1 | in2);

endmodule