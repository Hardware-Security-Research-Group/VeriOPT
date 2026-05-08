// 2-to-1 Multiplexer
module mux_2to1 (
    input  in0, // Step 2: Define 1-bit input in0
    input  in1, // Step 2: Define 1-bit input in1
    input  sel, // Step 2: Define 1-bit select input sel
    output out  // Step 2: Define 1-bit output out
);

// Step 3: Implement the multiplexer logic using basic gates
// Using continuous assignment to implement the logic equation:
// out = (in0 & ~sel) | (in1 & sel);

assign out = (in0 & ~sel) | (in1 & sel);

endmodule