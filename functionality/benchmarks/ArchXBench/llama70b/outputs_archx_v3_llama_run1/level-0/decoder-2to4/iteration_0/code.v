// NOT gate module
module not (
    output out,
    input in
);
assign out = ~in;
endmodule

// AND gate module
module and (
    output out,
    input a,
    input b,
    input c
);
assign out = a & b & c;
endmodule

// Step 1: Define the Module and Parameters
module decoder_2to4 (
    input  [1:0] in,
    input        enable,
    output [3:0] out
);

// Step 2: Implement the Logic for Each Output Bit
// For out[0]: out[0] = ~in[1] & ~in[0] & enable
// For out[1]: out[1] = ~in[1] &  in[0] & enable
// For out[2]: out[2] =  in[1] & ~in[0] & enable
// For out[3]: out[3] =  in[1] &  in[0] & enable

// Step 3: Implement the NOT Gate Instances
// Implement NOT gate instances for in[1], in[0], and enable
not i_not_in1 (not_in1, in[1]); // NOT gate instance for in[1]
not i_not_in0 (not_in0, in[0]); // NOT gate instance for in[0]

// Step 4: Implement the AND Gate Instances
// Implement AND gate instances for each output bit
and i_and_out0 (out0_temp, not_in1, not_in0, enable); // AND gate instance for out[0]
and i_and_out1 (out1_temp, not_in1, in[0], enable); // AND gate instance for out[1]
and i_and_out2 (out2_temp, in[1], not_in0, enable); // AND gate instance for out[2]
and i_and_out3 (out3_temp, in[1], in[0], enable); // AND gate instance for out[3]

// Step 5: Connect the Gates
// Connect the NOT gate instances and AND gate instances
// Already connected in the AND gate instances

// Step 6: Define the Output
// Define the output out as a 4-bit one-hot output bus
// Already defined in the module declaration

// Step 7: Add Enable Logic
// Add the enable logic to each output bit
and i_and_out0_final (out[0], out0_temp, enable); // Add enable logic to out[0]
and i_and_out1_final (out[1], out1_temp, enable); // Add enable logic to out[1]
and i_and_out2_final (out[2], out2_temp, enable); // Add enable logic to out[2]
and i_and_out3_final (out[3], out3_temp, enable); // Add enable logic to out[3]

endmodule