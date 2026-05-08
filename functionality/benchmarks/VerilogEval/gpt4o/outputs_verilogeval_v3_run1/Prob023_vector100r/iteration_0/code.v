module TopModule (
    input  [99:0] in,  // 100-bit input
    output [99:0] out  // 100-bit output
);

// Step 2: Reverse Logic
// Using a generate-for loop to reverse the bits in the 100-bit input
genvar i;
generate
    for (i = 0; i < 100; i = i + 1) begin
        assign out[i] = in[99-i];  // Assign bit from input to the reversed position in output
    end
endgenerate

// Step 3: Assign Output
// The output is directly assigned by the generate block above

endmodule