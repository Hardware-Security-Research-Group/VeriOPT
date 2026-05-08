module TopModule(
    input [31:0] in,
    output [31:0] out
);
    // Step1: Declare the module TopModule with input and output ports
    // input port in is a 32-bit vector and output port out is also a 32-bit vector
    
    // Step2: Use bit manipulation to reverse the byte order of the input vector
    // Split the 32-bit input vector into four 8-bit bytes
    // Then, the bytes are rearranged in reverse order to form the output vector
    // Step2a: Split the input vector into bytes
    // input vector: in[31:0] = {byte3[7:0], byte2[7:0], byte1[7:0], byte0[7:0]}
    // Step2b: Rearrange the bytes in reverse order
    // output vector: out[31:0] = {byte0[7:0], byte1[7:0], byte2[7:0], byte3[7:0]}
    
    // Step3: Use assign statement to assign the rearranged bytes to the output port out
    // The assign statement uses bit-slicing and concatenation to achieve the byte reversal
    // Step3a: Extract the bytes from the input vector
    // byte0 = in[7:0], byte1 = in[15:8], byte2 = in[23:16], byte3 = in[31:24]
    // Step3b: Concatenate the bytes in reverse order to form the output vector
    assign out = {in[7:0], in[15:8], in[23:16], in[31:24]}; 
    // The assign statement uses bit-slicing and concatenation to achieve the byte reversal
    
    // Step4: The module does not require any clock or reset signals as it is a combinational circuit
    // The module will use continuous assignment to assign the output vector out based on the input vector in
    // No additional code is required for this step
endmodule