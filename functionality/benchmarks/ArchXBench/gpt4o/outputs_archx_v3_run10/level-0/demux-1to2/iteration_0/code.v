// 1-to-2 Demultiplexer
module demux_1to2 (
    input  in,   // 1-bit data input
    input  sel,  // 1-bit select input
    output out0, // 1-bit output: active when sel = 0
    output out1  // 1-bit output: active when sel = 1
);

    // Step 2: Internal Signal Declaration
    // Declare a wire to hold the inverted value of sel
    wire sel_n;

    // Step 3: Implement NOT Gate
    // Sub-Step 3a: Create sel_n by inverting sel
    not u_not (
        .a(sel),    // input to NOT gate
        .y(sel_n)   // output of NOT gate
    );

    // Step 4: Implement AND Gates

    // Sub-Step 4a: AND gate for out0
    // Connect input 'in' and inverted select signal 'sel_n'
    and u_and0 (
        .a(in),     // input to AND gate
        .b(sel_n),  // inverted select input
        .y(out0)    // output of AND gate
    );

    // Sub-Step 4b: AND gate for out1
    // Connect input 'in' and select signal 'sel'
    and u_and1 (
        .a(in),     // input to AND gate
        .b(sel),    // select input
        .y(out1)    // output of AND gate
    );

endmodule