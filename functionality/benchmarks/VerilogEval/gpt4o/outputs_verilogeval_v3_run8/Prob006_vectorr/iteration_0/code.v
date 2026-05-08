module TopModule (
    input [7:0] in,   // Step 1: Declare the input port 'in' with 8 bits
    output [7:0] out  // Step 1: Declare the output port 'out' with 8 bits
);

    // Step 2 and Step 3: Reverse the bit order of 'in' and assign it to 'out'
    assign out[0] = in[7];  // Reverse and assign bit 7 of 'in' to bit 0 of 'out'
    assign out[1] = in[6];  // Reverse and assign bit 6 of 'in' to bit 1 of 'out'
    assign out[2] = in[5];  // Reverse and assign bit 5 of 'in' to bit 2 of 'out'
    assign out[3] = in[4];  // Reverse and assign bit 4 of 'in' to bit 3 of 'out'
    assign out[4] = in[3];  // Reverse and assign bit 3 of 'in' to bit 4 of 'out'
    assign out[5] = in[2];  // Reverse and assign bit 2 of 'in' to bit 5 of 'out'
    assign out[6] = in[1];  // Reverse and assign bit 1 of 'in' to bit 6 of 'out'
    assign out[7] = in[0];  // Reverse and assign bit 0 of 'in' to bit 7 of 'out'

endmodule