module TopModule (
    input [3:0] in,           // 4-bit input vector
    output [3:0] out_both,    // 4-bit output vector for both condition
    output [3:0] out_any,     // 4-bit output vector for any condition
    output [3:0] out_different // 4-bit output vector for different condition
);

    // Step 2: out_both Logic
    // Check if both current bit and left neighbor are '1'
    assign out_both[3] = 0;  // Not used
    assign out_both[2] = in[2] & in[3];  // Check in[2] and in[3]
    assign out_both[1] = in[1] & in[2];  // Check in[1] and in[2]
    assign out_both[0] = in[0] & in[1];  // Check in[0] and in[1]

    // Step 3: out_any Logic
    // Check if any current bit or right neighbor is '1'
    assign out_any[3] = in[3] | in[2];  // Check in[3] and in[2]
    assign out_any[2] = in[2] | in[1];  // Check in[2] and in[1]
    assign out_any[1] = in[1] | in[0];  // Check in[1] and in[0]
    assign out_any[0] = 0;  // Not used

    // Step 4: out_different Logic
    // Check if current bit is different from left neighbor (wrap around)
    assign out_different[3] = in[3] ^ in[0];  // Check in[3] and wrap with in[0]
    assign out_different[2] = in[2] ^ in[3];  // Check in[2] and in[3]
    assign out_different[1] = in[1] ^ in[2];  // Check in[1] and in[2]
    assign out_different[0] = in[0] ^ in[1];  // Check in[0] and in[1]

endmodule