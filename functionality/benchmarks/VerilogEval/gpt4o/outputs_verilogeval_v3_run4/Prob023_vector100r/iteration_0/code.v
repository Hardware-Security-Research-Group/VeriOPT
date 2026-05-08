module TopModule(
    input  [99:0] in,   // Step 1: Declare input port 'in' with a width of 100 bits
    output [99:0] out   // Step 1: Declare output port 'out' with a width of 100 bits
);

// Step 2: Implement bit reversal logic
genvar i;  // Declare a genvar for generating the loop
generate
    for (i = 0; i < 100; i = i + 1) begin : reverse_loop
        // Assign each bit of 'in' to the corresponding reversed position in 'out'
        assign out[i] = in[99-i];
    end
endgenerate

endmodule