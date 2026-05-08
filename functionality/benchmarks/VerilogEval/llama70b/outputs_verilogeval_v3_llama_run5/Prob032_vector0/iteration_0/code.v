module TopModule(
    input  [2:0] vec,  // Step 1: Module Declaration - Define the input port vec as a 3-bit vector
    output [2:0] outv,  // Step 1: Module Declaration - Define the output port outv as a 3-bit vector
    output       o2,   // Step 1: Module Declaration - Define the output port o2 as a 1-bit signal
    output       o1,   // Step 1: Module Declaration - Define the output port o1 as a 1-bit signal
    output       o0    // Step 1: Module Declaration - Define the output port o0 as a 1-bit signal
);

// Step 2: Output Vector Assignment - Assign the input vector vec to the output vector outv
assign outv = vec;  // This step involves a simple assignment statement to output the input vector as it is

// Step 3 and Step 4: Bit-Level Output Assignments and Implementation of Assignments
// Assign each bit of the input vector vec to the corresponding 1-bit output signals o0, o1, and o2
assign o0 = vec[0];  // Using bit-level indexing to assign the least significant bit of vec to o0
assign o1 = vec[1];  // Using bit-level indexing to assign the middle bit of vec to o1
assign o2 = vec[2];  // Using bit-level indexing to assign the most significant bit of vec to o2

endmodule