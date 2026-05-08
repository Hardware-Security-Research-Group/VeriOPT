module TopModule(
    input [2:0] vec,   // 3-bit input vector
    output [2:0] outv, // 3-bit output vector
    output o2,         // 1-bit output for vec[2]
    output o1,         // 1-bit output for vec[1]
    output o0          // 1-bit output for vec[0]
);

    // Step 3: Assign the input vector to the output vector
    assign outv = vec;

    // Step 4: Split input vector and connect each bit to a separate 1-bit output
    assign o2 = vec[2]; // Assign MSB of vec to o2
    assign o1 = vec[1]; // Assign middle bit of vec to o1
    assign o0 = vec[0]; // Assign LSB of vec to o0

endmodule