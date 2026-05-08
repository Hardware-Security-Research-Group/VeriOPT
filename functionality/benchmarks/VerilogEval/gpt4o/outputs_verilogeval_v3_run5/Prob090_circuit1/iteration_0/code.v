// Step 1: Module Declaration
module TopModule (
    input a,    // Input port a
    input b,    // Input port b
    output q    // Output port q
);

// Step 2: AND Logic
// Implementing combinational logic: q = a AND b
assign q = a & b;

endmodule