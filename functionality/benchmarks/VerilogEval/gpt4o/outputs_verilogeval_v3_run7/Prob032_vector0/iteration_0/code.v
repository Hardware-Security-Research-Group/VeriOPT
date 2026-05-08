module TopModule (
    input [2:0] vec,      // Step 2: Define the 3-bit input port 'vec'
    output [2:0] outv,    // Step 2: Define the 3-bit output port 'outv'
    output o2,            // Step 2: Define the 1-bit output port 'o2'
    output o1,            // Step 2: Define the 1-bit output port 'o1'
    output o0             // Step 2: Define the 1-bit output port 'o0'
);

// Step 3: Assign the input vector 'vec' directly to the output vector 'outv'
assign outv = vec;

// Step 3: Assign individual bits of 'vec' to the corresponding 1-bit outputs
assign o0 = vec[0];  // Assign bit 0 of 'vec' to output 'o0'
assign o1 = vec[1];  // Assign bit 1 of 'vec' to output 'o1'
assign o2 = vec[2];  // Assign bit 2 of 'vec' to output 'o2'

endmodule