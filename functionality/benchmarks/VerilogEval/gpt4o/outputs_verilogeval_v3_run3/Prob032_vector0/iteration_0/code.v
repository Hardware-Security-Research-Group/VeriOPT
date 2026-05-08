module TopModule(
    input [2:0] vec,    // Step 2: Define the 3-bit input vector 'vec'
    output [2:0] outv,  // Step 2: Define the 3-bit output vector 'outv'
    output o2,          // Step 2: Define the 1-bit output 'o2'
    output o1,          // Step 2: Define the 1-bit output 'o1'
    output o0           // Step 2: Define the 1-bit output 'o0'
);

// Step 3: Connect 'vec' to 'outv'
assign outv = vec;

// Step 3: Connect each bit of 'vec' to the corresponding output
assign o0 = vec[0];  // LSB of 'vec' to 'o0'
assign o1 = vec[1];  // Middle bit of 'vec' to 'o1'
assign o2 = vec[2];  // MSB of 'vec' to 'o2'

endmodule