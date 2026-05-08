// Step 1: Define the module and its ports
module mux_2to1 (
    input  in0,
    input  in1,
    input  sel,
    output out
);

// Step 2: Implement the 2-to-1 multiplexer logic
// Invert the sel signal using a NOT gate
wire not_sel;
assign not_sel = ~sel; // Invert the sel signal

// AND the in0 signal with the inverted sel signal using an AND gate
wire and_in0_not_sel;
assign and_in0_not_sel = in0 & not_sel; // AND in0 with not_sel

// AND the in1 signal with the sel signal using an AND gate
wire and_in1_sel;
assign and_in1_sel = in1 & sel; // AND in1 with sel

// OR the results of the two AND gates using an OR gate
assign out = and_in0_not_sel | and_in1_sel; // OR the results of the two AND gates

// Step 3: Assign the output signal
// The output signal is already assigned in the previous step

// Step 4: Ensure combinational logic
// The design is already combinational and only uses basic gates and continuous assignments

// Step 5: Finalize the module
// The module is now complete and meets all the design specifications and constraints

endmodule