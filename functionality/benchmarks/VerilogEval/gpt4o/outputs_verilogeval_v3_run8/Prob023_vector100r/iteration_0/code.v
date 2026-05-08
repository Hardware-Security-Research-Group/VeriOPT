module TopModule (
    input  [99:0] in,  // Step 1: Declare input port (100 bits)
    output [99:0] out  // Step 1: Declare output port (100 bits)
);

// Step 2 & 3: Implement the reversal logic and assign the reversed bits to the output
genvar i;  // Declare a generate variable for the loop
generate
    for (i = 0; i < 100; i = i + 1) begin : bit_reversal
        // Assign each bit of 'in' to the corresponding reversed position in 'out'
        assign out[i] = in[99-i];
    end
endgenerate

endmodule