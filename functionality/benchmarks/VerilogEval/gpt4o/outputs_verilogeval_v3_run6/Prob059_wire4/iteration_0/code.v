module TopModule(
    input a,    // Step 1: Declare input port a
    input b,    // Step 1: Declare input port b
    input c,    // Step 1: Declare input port c
    output w,   // Step 1: Declare output port w
    output x,   // Step 1: Declare output port x
    output y,   // Step 1: Declare output port y
    output z    // Step 1: Declare output port z
);

// Step 2: Input/Output Port Mapping
assign w = a;  // Map input a to output w
assign x = b;  // Map input b to output x
assign y = b;  // Map input b to output y
assign z = c;  // Map input c to output z

// Step 3: Comments and Documentation
// Each assign statement directly connects an input to its corresponding output

endmodule