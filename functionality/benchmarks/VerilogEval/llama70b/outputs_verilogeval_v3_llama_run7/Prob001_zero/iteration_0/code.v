// step1: Declare the module TopModule with the specified interface
// The module should have an output port named "zero" which is one bit wide
module TopModule(
    output zero
);

// step2: Assign a constant value to the output port "zero"
// Since the output should always be LOW, assign the value 0 to the output port "zero"
assign zero = 1'b0;

endmodule