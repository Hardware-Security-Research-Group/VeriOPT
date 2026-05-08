// 1-to-2 Demultiplexer
module demux_1to2 (
    input  in,    // Step 2: Define 1-bit data input
    input  sel,   // Step 2: Define 1-bit select input
    output out0,  // Step 2: Define 1-bit output, active when sel = 0
    output out1   // Step 2: Define 1-bit output, active when sel = 1
);

    // Step 3: Logic Implementation

    wire not_sel; // Intermediate wire for inverted select signal

    // Implement NOT gate
    not u_not (
        .a(sel), // Input to NOT gate
        .y(not_sel) // Output of NOT gate (inverted select)
    );

    // Implement AND gate for out0
    and u_and0 (
        .a(in),      // Input 1 for AND gate
        .b(not_sel), // Input 2 for AND gate (inverted select)
        .y(out0)     // Output of AND gate (out0)
    );

    // Implement AND gate for out1
    and u_and1 (
        .a(in),    // Input 1 for AND gate
        .b(sel),   // Input 2 for AND gate (original select)
        .y(out1)   // Output of AND gate (out1)
    );

endmodule

// Helper NOT gate module
module not (
    input a,       // Input to NOT gate
    output y       // Output of NOT gate
);
    assign y = ~a; // NOT operation
endmodule

// Helper AND gate module
module and (
    input a,       // Input 1 to AND gate
    input b,       // Input 2 to AND gate
    output y       // Output of AND gate
);
    assign y = a & b; // AND operation
endmodule