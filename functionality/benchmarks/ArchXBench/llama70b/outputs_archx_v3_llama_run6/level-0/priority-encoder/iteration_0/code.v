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
    //          out[1] = in[3] | (in[2] & ~in[3])
    //          out[0] = in[1] | (in[0] & ~in[1] & ~in[2] & ~in[3])
    assign out[1] = in[3] | (in[2] & ~in[3]);
    assign out[0] = (in[1] & ~in[3] & ~in[2]) | (in[0] & ~in[3] & ~in[2] & ~in[1]);

endmodule