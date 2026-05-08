// Define the top-level module for the 2-to-4 decoder
module decoder_2to4 (
    input  [1:0] in,       // 2-bit binary input
    input        enable,   // Enable signal
    output [3:0] out       // 4-bit one-hot output
);

    // Step 2: Use NOT Gates for Input Inversion
    wire not_in0, not_in1;
    
    // Instantiate NOT gate for in[0]
    not u_not0 (
        .a(in[0]),
        .y(not_in0)
    );

    // Instantiate NOT gate for in[1]
    not u_not1 (
        .a(in[1]),
        .y(not_in1)
    );

    // Step 3: Use AND Gates for One-Hot Encoding
    // Instantiate AND gate for out[0]: ~in[1] & ~in[0] & enable
    and u_and0 (
        .a1(not_in1),
        .a2(not_in0),
        .a3(enable),
        .y(out[0])
    );

    // Instantiate AND gate for out[1]: ~in[1] & in[0] & enable
    and u_and1 (
        .a1(not_in1),
        .a2(in[0]),
        .a3(enable),
        .y(out[1])
    );

    // Instantiate AND gate for out[2]: in[1] & ~in[0] & enable
    and u_and2 (
        .a1(in[1]),
        .a2(not_in0),
        .a3(enable),
        .y(out[2])
    );

    // Instantiate AND gate for out[3]: in[1] & in[0] & enable
    and u_and3 (
        .a1(in[1]),
        .a2(in[0]),
        .a3(enable),
        .y(out[3])
    );

endmodule

// Helper module definitions for NOT and AND gates

// NOT gate module
module not (
    input a,     // Input
    output y     // Output (inverted input)
);
    assign y = ~a;
endmodule

// 3-input AND gate module
module and (
    input a1,    // First input
    input a2,    // Second input
    input a3,    // Third input
    output y     // Output (AND of inputs)
);
    assign y = a1 & a2 & a3;
endmodule