`timescale 1ns/1ns

// Step1: Declare the module TopModule with the input port in and output port out.
module TopModule(
    input in, // input port
    output out // output port
);

// Step2: Use a continuous assignment statement to assign the value of the input port in to the output port out.
// This is a combinational assignment, so it will be executed continuously.
assign out = in; // assign the value of in to out

endmodule