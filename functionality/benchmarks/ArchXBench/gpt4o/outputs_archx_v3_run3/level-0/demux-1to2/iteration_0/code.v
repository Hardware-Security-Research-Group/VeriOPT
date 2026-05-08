// 1-to-2 Demultiplexer
module demux_1to2 (
    input  in,   // 1-bit data input
    input  sel,  // 1-bit select input
    output out0, // 1-bit output: active when sel = 0
    output out1  // 1-bit output: active when sel = 1
);

// Step 2: Wire Declarations
wire sel_not; // Wire to hold the inverted value of 'sel'

// Step 3: Invert the Select Line
// Use a NOT gate to invert the 'sel' signal
not(sel_not, sel);

// Step 4: Implement Logic for 'out0'
// Use an AND gate to connect 'in' and 'sel_not'
// 'out0' should be active when 'sel' is 0
and(out0, in, sel_not);

// Step 5: Implement Logic for 'out1'
// Use an AND gate to connect 'in' and 'sel'
// 'out1' should be active when 'sel' is 1
and(out1, in, sel);

endmodule