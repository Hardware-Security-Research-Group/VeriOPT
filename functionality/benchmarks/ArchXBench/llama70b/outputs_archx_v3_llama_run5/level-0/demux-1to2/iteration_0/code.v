// 1-to-2 Demultiplexer
module demux_1to2 (
    input  in,
    input  sel,
    output out0,
    output out1
);

// Step 1: Define the module and ports
// (Already defined above)

// Step 2: Implement the logic for out0
// out0 = in AND NOT(sel)
// We need an inverter and an AND gate
// Step 2a: Create a wire for the inverted sel signal
wire not_sel; 
// Step 2b: Assign the inverted sel signal to the wire
assign not_sel = ~sel; // Invert the sel signal
// Step 2c: Assign the output of the AND gate to out0
assign out0 = in & not_sel; // AND gate for out0

// Step 3: Implement the logic for out1
// out1 = in AND sel
// Step 3a: Assign the output of the AND gate to out1
assign out1 = in & sel; // AND gate for out1

// Step 4: Instantiate the gates
// (Not necessary in this case, as we are using assign statements)

endmodule