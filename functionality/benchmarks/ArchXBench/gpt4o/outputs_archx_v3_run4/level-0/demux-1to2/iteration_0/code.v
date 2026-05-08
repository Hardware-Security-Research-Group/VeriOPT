// 1-to-2 Demultiplexer
module demux_1to2 (
    input  in,    // 1-bit data input
    input  sel,   // 1-bit select input
    output out0,  // 1-bit output: active when sel = 0
    output out1   // 1-bit output: active when sel = 1
);

    // Step 2: Declare Internal Wires
    wire not_sel; // Internal wire for inverted select signal

    // Step 3: Inverter Logic
    // Implement a NOT gate to invert the 'sel' signal
    assign not_sel = ~sel;

    // Step 4: AND Gate Logic for 'out0'
    // Use an AND gate to combine 'in' with 'not_sel'
    assign out0 = in & not_sel;

    // Step 5: AND Gate Logic for 'out1'
    // Use an AND gate to combine 'in' with 'sel'
    assign out1 = in & sel;

    // Step 6: Output Assignment
    // Outputs are directly connected to the AND gate results

endmodule