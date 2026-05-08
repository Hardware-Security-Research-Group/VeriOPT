// Define the NOT gate module
module not_gate (
    input  a,
    output y
);
    assign y = ~a;
endmodule

// Define the AND gate module
module and_gate (
    input  a,
    input  b,
    input  c,
    output y
);
    assign y = a & b & c;
endmodule

// Define the 2-to-4 decoder module
module decoder_2to4 (
    input  [1:0] in,
    input        enable,
    output [3:0] out
);

    // Implementation Step 1: Define the module and ports
    // Already done in the module definition above

    // Implementation Step 2: Implement the decoder logic
    // Use NOT gates to invert the in signals
    wire inv_in1, inv_in0;
    not_gate not_in1 (.a(in[1]), .y(inv_in1));  // Invert in[1]
    not_gate not_in0 (.a(in[0]), .y(inv_in0));  // Invert in[0]

    // Implementation Step 3: Implement the one-hot encoding
    // Use AND gates to combine the inverted in signals with the enable signal
    and_gate and_out0 (.a(inv_in1), .b(inv_in0), .c(enable), .y(out[0]));  // out[0] = ~in[1] & ~in[0] & enable
    and_gate and_out1 (.a(inv_in1), .b(in[0]), .c(enable), .y(out[1]));     // out[1] = ~in[1] & in[0] & enable
    and_gate and_out2 (.a(in[1]), .b(inv_in0), .c(enable), .y(out[2]));     // out[2] = in[1] & ~in[0] & enable
    and_gate and_out3 (.a(in[1]), .b(in[0]), .c(enable), .y(out[3]));       // out[3] = in[1] & in[0] & enable

    // Implementation Step 4: Use clear, named port mappings and instance labels
    // Already done in the module definition and instance labels above

    // Implementation Step 5: Structural implementation
    // Already done using NOT and AND gate instances above

endmodule