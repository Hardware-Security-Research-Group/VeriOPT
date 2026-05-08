// 1-to-2 Demultiplexer
module demux_1to2 (
    input  in,    // 1-bit data input
    input  sel,   // 1-bit select input
    output out0,  // 1-bit output: active when sel = 0
    output out1   // 1-bit output: active when sel = 1
);

// Step 1: Implement the NOT gate
wire not_sel;     // Wire to hold the inverted value of sel
not u_not (not_sel, sel); // Invert the sel signal to produce not_sel

// Step 2: Implement the first AND gate for out0
// Route the in signal to out0 when sel is 0
and u_and0 (out0, in, not_sel);

// Step 3: Implement the second AND gate for out1
// Route the in signal to out1 when sel is 1
and u_and1 (out1, in, sel);

endmodule