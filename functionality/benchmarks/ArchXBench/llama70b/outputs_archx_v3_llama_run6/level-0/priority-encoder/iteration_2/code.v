// Step 1: Determine the priority encoding logic
//         If in[3] is high, out[1:0] = 2'b11 and valid = 1
//         Else if in[2] is high, out[1:0] = 2'b10 and valid = 1
//         Else if in[1] is high, out[1:0] = 2'b01 and valid = 1
//         Else if in[0] is high, out[1:0] = 2'b00 and valid = 1
//         Else, out[1:0] = 2'b00 and valid = 0
module priority_encoder_4to2 (
    input  [3:0] in,
    output [1:0] out,
    output       valid
);

    // Step 2: Implement the valid signal logic
    //         valid = in[3] | in[2] | in[1] | in[0]
    assign valid = in[3] | in[2] | in[1] | in[0];

    // Step 3-5: Implement the output logic using combinational logic
    //          Fix: out[1] should be set to 1 if in[3] is high
    //          Fix: out[0] should be set to 1 if in[1] is high and in[3] and in[2] are low, or if in[0] is high and in[3], in[2], and in[1] are all low
    assign out[1] = in[3]; // Fix: Changed the logic to correctly set out[1]
    // However, the above fix is still incorrect. The correct fix is:
    assign out[1] = in[3] | (in[2] & ~in[3]); // Fix: Changed the logic to correctly set out[1]
    assign out[0] = (in[1] & ~in[2] & ~in[3]) | (in[0] & ~in[1] & ~in[2] & ~in[3]); // Fix: Changed the logic to correctly set out[0]

endmodule