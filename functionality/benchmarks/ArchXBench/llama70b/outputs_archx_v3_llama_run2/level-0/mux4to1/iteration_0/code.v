// Step 1: Define the 2-to-1 Multiplexer Module (mux2to1)
module mux2to1 (
    input  in0,
    input  in1,
    input  sel,
    output out
);
    // Implement the 2-to-1 multiplexer logic
    always @(*)
    begin
        // Step 1: If sel is 0, select in0; otherwise, select in1
        if (sel == 0)
            out = in0;
        else
            out = in1;
    end
endmodule

// Step 4: Define the 4-to-1 Multiplexer Module (mux_4to1)
module mux_4to1 (
    input  [3:0] in,
    input  [1:0] sel,
    output       out
);
    // Step 2: Instantiate the 2-to-1 Multiplexers
    wire u0_out, u1_out; // Outputs of u0 and u1
    mux2to1 u0 (.in0(in[0]), .in1(in[1]), .sel(sel[0]), .out(u0_out));
    mux2to1 u1 (.in0(in[2]), .in1(in[3]), .sel(sel[0]), .out(u1_out));
    mux2to1 u2 (.in0(u0_out), .in1(u1_out), .sel(sel[1]), .out(out));
    // Step 3: Connect the Inputs and Outputs
    // Already connected through the port mappings above
endmodule