module TopModule (
    input [7:0] in,
    output [31:0] out
);

    // Step 1: Extract the sign bit
    // Extract the most significant bit (MSB) of the input number 'in'
    wire sign_bit = in[7]; // sign_bit stores the MSB of 'in'

    // Step 2: Replicate the sign bit
    // Replicate 'sign_bit' 24 times to create a 24-bit signal
    wire [23:0] replicated_sign_bit = {24{sign_bit}}; // replicate 'sign_bit' 24 times

    // Step 3: Concatenate the replicated sign bit with the input number
    // Concatenate the 24-bit replicated sign bit with the 8-bit input number 'in' to form the 32-bit output signal 'out'
    assign out = {replicated_sign_bit, in}; // concatenate 'replicated_sign_bit' with 'in'

endmodule