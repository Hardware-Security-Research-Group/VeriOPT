module TopModule(
    input  [31:0] in,
    output [31:0] out
);

// step1: Declare the input and output ports as specified in the problem statement
// Input port: in (32 bits)
// Output port: out (32 bits)

// step2: Use a simple assignment statement to reverse the byte order of the input vector
// step3: The assignment statement uses bit-slicing to extract the individual bytes from the input vector and assign them to the correct positions in the output vector
// step4: The module does not require any additional logic or control signals, as the byte order reversal is a simple bitwise operation
assign out = {in[7:0], in[15:8], in[23:16], in[31:24]}; // Reversing the byte order of the input vector

endmodule