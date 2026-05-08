// step1: Declare the module TopModule with the specified interface.
module TopModule (
    // a. The module should have no input ports.
    // b. The module should have one output port zero of width 1 bit.
    output zero
);

// step2: Assign the output port zero to a constant LOW value.
// a. This can be done using a simple assignment statement.
// b. The output port zero should always be LOW, regardless of any input conditions.
assign zero = 1'b0; // Assigning zero to a constant LOW value

// step3: There are no additional logic or functionality required for this module, 
// as it simply outputs a constant LOW value.
// No additional code required for this step

endmodule