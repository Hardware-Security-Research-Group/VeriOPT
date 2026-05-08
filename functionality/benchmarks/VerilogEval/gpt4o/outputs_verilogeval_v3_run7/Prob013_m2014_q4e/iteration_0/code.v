module TopModule (
    input in1,      // 1a. Declare input port in1
    input in2,      // 1a. Declare input port in2
    output out      // 1b. Declare output port out
);

// 2a. Implement the NOR gate logic using the nor operator
// 2b. Assign the result of the NOR operation to the output out
assign out = ~(in1 | in2);

endmodule