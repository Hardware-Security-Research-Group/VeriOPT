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
    // Fix: Use ordered port connections for NOT gate
    not u_not (
        sel_n,  // output of NOT gate
        sel     // input to NOT gate
    );

    // Step 4: Implement AND Gates

    // Sub-Step 4a: AND gate for out0
    // Fix: Use ordered port connections for AND gate
    and u_and0 (
        out0,   // output of AND gate
        in,     // input to AND gate
        sel_n   // inverted select input
    );

    // Sub-Step 4b: AND gate for out1
    // Fix: Use ordered port connections for AND gate
    and u_and1 (
        out1,   // output of AND gate
        in,     // input to AND gate
        sel     // select input
    );

endmodule