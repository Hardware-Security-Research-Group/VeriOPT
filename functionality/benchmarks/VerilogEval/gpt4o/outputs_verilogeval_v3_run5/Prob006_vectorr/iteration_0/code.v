module TopModule(
    input  [7:0] in,   // Step 1: Declare the input port 'in' as an 8-bit wide bus
    output [7:0] out   // Step 1: Declare the output port 'out' as an 8-bit wide bus
);

    // Step 2: Implement the logic to reverse the bit order of the input bus
    // Sub-step 2a: Assign each bit of the output port 'out' to the corresponding reversed bit from the input port 'in'
    assign out[7] = in[0]; // out[7] gets the value of in[0]
    assign out[6] = in[1]; // out[6] gets the value of in[1]
    assign out[5] = in[2]; // out[5] gets the value of in[2]
    assign out[4] = in[3]; // out[4] gets the value of in[3]
    assign out[3] = in[4]; // out[3] gets the value of in[4]
    assign out[2] = in[5]; // out[2] gets the value of in[5]
    assign out[1] = in[6]; // out[1] gets the value of in[6]
    assign out[0] = in[7]; // out[0] gets the value of in[7]

endmodule // Step 3: End of module declaration