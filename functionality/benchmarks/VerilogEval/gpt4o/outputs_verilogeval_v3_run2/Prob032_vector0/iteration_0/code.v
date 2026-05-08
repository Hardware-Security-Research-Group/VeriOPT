module TopModule (
    input [2:0] vec,      // Step 2: Define the 3-bit input port
    output [2:0] outv,    // Step 2: Define the 3-bit output port
    output o2,            // Step 2: Define 1-bit output port for vec[2]
    output o1,            // Step 2: Define 1-bit output port for vec[1]
    output o0             // Step 2: Define 1-bit output port for vec[0]
);

// Step 3: Assign the input vector 'vec' to the output vector 'outv'
assign outv = vec;

// Step 4: Split the input vector 'vec' into separate 1-bit outputs
assign o0 = vec[0];      // Assign bit 0 of vec to o0
assign o1 = vec[1];      // Assign bit 1 of vec to o1
assign o2 = vec[2];      // Assign bit 2 of vec to o2

endmodule