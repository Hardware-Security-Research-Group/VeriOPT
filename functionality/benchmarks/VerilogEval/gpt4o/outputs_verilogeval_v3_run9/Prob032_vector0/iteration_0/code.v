module TopModule(
    input [2:0] vec,      // 1a: Declare input vector 'vec' with 3 bits
    output [2:0] outv,    // 1b: Declare output vector 'outv' with 3 bits
    output o2,            // 1b: Declare 1-bit output 'o2'
    output o1,            // 1b: Declare 1-bit output 'o1'
    output o0             // 1b: Declare 1-bit output 'o0'
);

// 2a: Connect the input vector 'vec' to the output vector 'outv'
assign outv = vec;

// 2b: Connect individual bits of 'vec' to the respective outputs
assign o0 = vec[0];  // Connect LSB of 'vec' to 'o0'
assign o1 = vec[1];  // Connect middle bit of 'vec' to 'o1'
assign o2 = vec[2];  // Connect MSB of 'vec' to 'o2'

endmodule