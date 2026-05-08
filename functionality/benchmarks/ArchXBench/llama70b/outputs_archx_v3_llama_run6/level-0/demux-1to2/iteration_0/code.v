// Step 1: Define the NOT gate module
module not_gate(input a, output y);
    // Implementation of NOT gate
    assign y = ~a;
endmodule

// Step 2: Define the AND gate module
module and_gate(input a, input b, output y);
    // Implementation of AND gate
    assign y = a & b;
endmodule

// Step 3: Define the 1-to-2 demultiplexer module
module demux_1to2 (
    input  in,
    input  sel,
    output out0,
    output out1
);
    // Step 4: Implement the logic for out0 and out1 using NOT and AND gates
    wire not_sel; // wire to hold the inverted sel signal
    not_gate not_gate_inst (.a(sel), .y(not_sel)); // Instantiate NOT gate
    
    // Step 5: Instantiate AND gates for out0 and out1
    and_gate and_gate_out0 (.a(in), .b(not_sel), .y(out0)); // out0 = in AND NOT(sel)
    and_gate and_gate_out1 (.a(in), .b(sel), .y(out1)); // out1 = in AND sel
endmodule