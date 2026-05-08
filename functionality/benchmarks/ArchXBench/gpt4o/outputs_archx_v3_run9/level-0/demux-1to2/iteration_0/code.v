// 1-to-2 Demultiplexer using basic logic gates
module demux_1to2 (
    input  in,    // 1-bit data input
    input  sel,   // 1-bit select input
    output out0,  // 1-bit output: active when sel = 0
    output out1   // 1-bit output: active when sel = 1
);

    // Step 4: Implement the NOT Gate for `sel`
    wire sel_not;
    not u_not(sel_not, sel);  // Create the inverse of `sel`

    // Step 2: Implement the Logic for `out0`
    and u_and0(out0, in, sel_not);  // `out0 = in AND NOT(sel)`

    // Step 3: Implement the Logic for `out1`
    and u_and1(out1, in, sel);  // `out1 = in AND sel`

endmodule