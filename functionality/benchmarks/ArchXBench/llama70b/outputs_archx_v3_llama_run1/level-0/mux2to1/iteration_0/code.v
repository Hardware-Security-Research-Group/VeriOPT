// 2-to-1 Multiplexer
module mux_2to1 (
    input  in0,
    input  in1,
    input  sel,
    output out
);

// Step 1: Declare the module (already done above)

// Step 2.1: Use the NOT gate to invert the sel signal
wire not_sel; // Declare a wire to hold the inverted sel signal
assign not_sel = ~sel; // Use the NOT operator to invert the sel signal

// Step 2.2: Use the AND gate to perform the following operations
//          in0 AND ~sel (i.e., in0 AND NOT sel)
//          in1 AND sel
wire and_out0; // Declare a wire to hold the result of in0 AND ~sel
wire and_out1; // Declare a wire to hold the result of in1 AND sel
assign and_out0 = in0 & not_sel; // Use the AND operator to perform in0 AND ~sel
assign and_out1 = in1 & sel; // Use the AND operator to perform in1 AND sel

// Step 2.3: Use the OR gate to combine the results of the two AND operations
// Step 3: Assign the output out to the result of the multiplexer logic
assign out = and_out0 | and_out1; // Use the OR operator to combine the results and assign to out

endmodule