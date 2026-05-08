// Define the NOT gate module
module not (
    output out, // Output of the NOT gate
    input in // Input to the NOT gate
);
    // Fix: Replaced always_comb with assign for combinational logic
    assign out = ~in; // Fix: Used bitwise NOT operator to invert the input
endmodule

// Define the AND gate module
module and (
    output out, // Output of the AND gate
    input a, // First input to the AND gate
    input b, // Second input to the AND gate
    input c // Third input to the AND gate
);
    // Fix: Replaced always_comb with assign for combinational logic
    assign out = a & b & c; // Fix: Used bitwise AND operator to perform the AND operation
endmodule

// Define the 2-to-4 decoder module
module decoder_2to4 (
    input [1:0] in, // 2-bit input to the decoder
    input enable, // Enable signal for the decoder
    output [3:0] out // 4-bit output of the decoder
);
    // Create wires to hold the inverted inputs
    wire not_in1, not_in0; // Wires to hold the inverted inputs
    // Instantiate the NOT gates to invert the inputs
    not u_not_in1 (not_in1, in[1]); // Fix: Inverted in[1]
    not u_not_in0 (not_in0, in[0]); // Fix: Inverted in[0]

    // Instantiate the AND gates to perform the decoding
    wire and_out0, and_out1, and_out2, and_out3;
    and u_and_out0 (and_out0, not_in1, not_in0, enable); // Fix: Implemented AND operation for out[0]
    and u_and_out1 (and_out1, not_in1, in[0], enable); // Fix: Implemented AND operation for out[1]
    and u_and_out2 (and_out2, in[1], not_in0, enable); // Fix: Implemented AND operation for out[2]
    and u_and_out3 (and_out3, in[1], in[0], enable); // Fix: Implemented AND operation for out[3]

    // Fix: Added check for enable signal using conditional assignment
    assign out[0] = enable ? and_out0 : 1'b0; // Fix: Assigned AND gate output to out[0] when enable is high
    assign out[1] = enable ? and_out1 : 1'b0; // Fix: Assigned AND gate output to out[1] when enable is high
    assign out[2] = enable ? and_out2 : 1'b0; // Fix: Assigned AND gate output to out[2] when enable is high
    assign out[3] = enable ? and_out3 : 1'b0; // Fix: Assigned AND gate output to out[3] when enable is high
endmodule