// Step 1: Define the 2-to-1 Multiplexer Module (mux2to1)
module mux2to1 (
    input [1:0] in,  // 2-bit input bus
    input sel,      // 1-bit select signal
    output out      // 1-bit output
);
    // Implement the 2-to-1 multiplexer logic using combinational logic
    assign out = sel ? in[1] : in[0];
endmodule

// Step 2: Define the 4-to-1 Multiplexer Module (mux_4to1)
module mux_4to1 (
    input [3:0] in,  // 4-bit input bus
    input [1:0] sel, // 2-bit select signal
    output out       // 1-bit output
);
    // Step 3: First Level of Multiplexing
    // Instantiate two instances of the mux2to1 module: u0 and u1
    wire u0_out, u1_out;  // Outputs of u0 and u1
    mux2to1 u0 (.in({in[1], in[0]}), .sel(sel[0]), .out(u0_out));
    mux2to1 u1 (.in({in[3], in[2]}), .sel(sel[0]), .out(u1_out));

    // Step 4: Second Level of Multiplexing
    // Instantiate one instance of the mux2to1 module: u2
    mux2to1 u2 (.in({u1_out, u0_out}), .sel(sel[1]), .out(out));
endmodule