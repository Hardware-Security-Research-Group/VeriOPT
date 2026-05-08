// Define the NOT gate module
module not (
    output out, // Output of the NOT gate
    input in // Input to the NOT gate
);
    // Implementation of the NOT gate
    assign out = ~in; // Use bitwise NOT operator to invert the input
endmodule

// Define the AND gate module
module and (
    output out, // Output of the AND gate
    input a, // First input to the AND gate
    input b, // Second input to the AND gate
    input c // Third input to the AND gate
);
    // Implementation of the AND gate
    assign out = a & b & c; // Use bitwise AND operator to perform the AND operation
endmodule

// Define the 2-to-4 decoder module
module decoder_2to4 (
    input  [1:0] in, // 2-bit input to the decoder
    input        enable, // Enable signal for the decoder
    output [3:0] out // 4-bit output of the decoder
);
    // Create wires to hold the inverted inputs
    wire not_in1, not_in0; // Wires to hold the inverted inputs
    // Instantiate the NOT gates to invert the inputs
    not u_not_in1 (not_in1, in[1]); // Fix: Changed port mapping to correct order
    not u_not_in0 (not_in0, in[0]); // Fix: Changed port mapping to correct order

    // Instantiate the AND gates to perform the decoding
    and u_and_out0 (out[0], not_in1, not_in0, enable); // Fix: Changed port mapping to correct order
    and u_and_out1 (out[1], not_in1, in[0], enable); // Fix: Changed port mapping to correct order
    and u_and_out2 (out[2], in[1], not_in0, enable); // Fix: Changed port mapping to correct order
    and u_and_out3 (out[3], in[1], in[0], enable); // Fix: Changed port mapping to correct order
endmodule