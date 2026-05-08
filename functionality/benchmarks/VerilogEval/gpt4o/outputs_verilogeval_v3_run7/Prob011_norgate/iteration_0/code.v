module TopModule (
    input a,  // Step1: Declare input port 'a'
    input b,  // Step1: Declare input port 'b'
    output out // Step1: Declare output port 'out'
);

// Step2 & Step3: Implement NOR gate logic using an assign statement
assign out = ~(a | b); // NOR operation: output is high only when both inputs are low

endmodule // Step4: End of module