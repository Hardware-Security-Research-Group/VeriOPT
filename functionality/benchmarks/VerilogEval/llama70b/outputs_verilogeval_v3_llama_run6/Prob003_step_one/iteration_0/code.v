module TopModule(
    // step1: Declare the module TopModule with the specified interface
    // a. The module should have no input ports.
    // b. The module should have one output port 'one' of width 1 bit.
    output one
);

// step2: Assign a constant value to the output port 'one'
// a. Since the output port 'one' should always drive a logic high value, we can assign it a constant value of 1.
assign one = 1'b1;

endmodule