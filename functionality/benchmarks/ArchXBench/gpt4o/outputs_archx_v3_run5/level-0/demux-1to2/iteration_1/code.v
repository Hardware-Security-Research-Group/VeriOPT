// 1-to-2 Demultiplexer
module demux_1to2 (
    input  in,    // 1-bit data input
    input  sel,   // 1-bit select input
    output out0,  // 1-bit output: active when sel = 0
    output out1   // 1-bit output: active when sel = 1
);

    // Step 2: Intermediate Signals
    wire sel_not;

    // Step 3: Implement the NOT Gate
    // Fix: Changed to positional connection for NOT gate
    not u_not (sel_not, sel);

    // Step 4: Implement the AND Gates
    // Fix: Changed to positional connection for AND gates
    // AND gate for out0: out0 = in AND NOT(sel)
    and u_and0 (out0, in, sel_not);

    // AND gate for out1: out1 = in AND sel
    and u_and1 (out1, in, sel);

endmodule