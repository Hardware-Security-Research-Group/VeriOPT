module TopModule (
    input [2:0] vec,    // Step 1: Declare the 3-bit input vector
    output [2:0] outv,  // Step 1: Declare the 3-bit output vector
    output o2,          // Step 1: Declare the 1-bit output o2
    output o1,          // Step 1: Declare the 1-bit output o1
    output o0           // Step 1: Declare the 1-bit output o0
);

// Step 2: Connect the input vector 'vec' to the output vector 'outv'
assign outv = vec;

// Step 3: Split the input vector 'vec' into individual bits for outputs
assign o0 = vec[0];  // Connect the least significant bit of 'vec' to 'o0'
assign o1 = vec[1];  // Connect the middle bit of 'vec' to 'o1'
assign o2 = vec[2];  // Connect the most significant bit of 'vec' to 'o2'

endmodule