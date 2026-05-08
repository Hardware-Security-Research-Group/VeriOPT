module TopModule(
    input  [99:0] in,   // Step 1: Declare input port 'in' with 100 bits
    output [99:0] out   // Step 1: Declare output port 'out' with 100 bits
);

    // Step 2: Bit Reversal Logic
    genvar i; // Declare a generate variable for loop iteration
    generate
        // Create a loop from 0 to 99 to reverse the bits
        for (i = 0; i < 100; i = i + 1) begin : bit_reversal
            // Assign input bits to output in reverse order
            assign out[i] = in[99-i]; // Step 2: Reversing the bit order
        end
    endgenerate

endmodule