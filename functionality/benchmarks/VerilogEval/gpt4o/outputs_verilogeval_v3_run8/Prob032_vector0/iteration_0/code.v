module TopModule(
    input [2:0] vec,   // Step 2: Declare 'vec' as a 3-bit input
    output [2:0] outv, // Step 2: Declare 'outv' as a 3-bit output
    output o2,         // Step 2: Declare 'o2' as a 1-bit output
    output o1,         // Step 2: Declare 'o1' as a 1-bit output
    output o0          // Step 2: Declare 'o0' as a 1-bit output
);

    // Step 3: Assign the input 'vec' to the output 'outv'
    assign outv = vec;

    // Step 4: Split 'vec' into individual bits and assign them to o0, o1, and o2
    assign o0 = vec[0]; // Assign 'o0' to bit 0 of 'vec'
    assign o1 = vec[1]; // Assign 'o1' to bit 1 of 'vec'
    assign o2 = vec[2]; // Assign 'o2' to bit 2 of 'vec'

endmodule