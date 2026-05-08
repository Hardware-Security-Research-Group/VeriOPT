// 2-to-1 Multiplexer
module mux_2to1 (
    input  in0,
    input  in1,
    input  sel,
    output out
);

// Step 1: Declare the module with the specified input and output ports
// (Already done in the module declaration)

// Step 2: Implement the logic
// a. Invert the sel signal to get ~sel
wire not_sel; // Declare a wire to hold the inverted sel signal
assign not_sel = ~sel; // Invert the sel signal

// b. Perform an AND operation between in0 and ~sel
wire and_in0_not_sel; // Declare a wire to hold the result of the AND operation
assign and_in0_not_sel = in0 & not_sel; // Perform the AND operation

// c. Perform an AND operation between in1 and sel
wire and_in1_sel; // Declare a wire to hold the result of the AND operation
assign and_in1_sel = in1 & sel; // Perform the AND operation

// d. Perform an OR operation between the results of steps b and c
// Step 3: Use basic gates (AND, OR, NOT)
// Step 4: Assign the output
assign out = and_in0_not_sel | and_in1_sel; // Perform the OR operation and assign the result to the output

endmodule