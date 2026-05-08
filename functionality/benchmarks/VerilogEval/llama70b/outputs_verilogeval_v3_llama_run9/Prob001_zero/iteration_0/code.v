// Step 1: Declare the module TopModule with the specified interface
// a. The module should have no input ports
// b. The module should have one output port named "zero"
module TopModule (
    // output port "zero" with a width of 1 bit
    output zero
);

// Step 2: Assign the output port "zero" to a constant LOW value
// a. Use an assign statement to set the value of "zero" to 0
assign zero = 1'b0; // Assigning the output port "zero" to a constant LOW value (0)

endmodule