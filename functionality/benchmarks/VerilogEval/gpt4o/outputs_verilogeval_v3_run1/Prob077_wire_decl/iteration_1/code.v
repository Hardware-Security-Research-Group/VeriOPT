module TopModule(
    input a, 
    input b, 
    input c, 
    input d, 
    output out, 
    output out_n
);

// Step 2: Declare Internal Wires
wire and1_out; // Intermediate wire for first AND gate output
wire and2_out; // Intermediate wire for second AND gate output

// Step 3a: Implement the first AND gate using positional connections
// Fix: Use positional connections instead of named connections
and and_gate1 (
    and1_out, // Output
    a,        // Input 1
    b         // Input 2
);

// Step 3b: Implement the second AND gate using positional connections
// Fix: Use positional connections instead of named connections
and and_gate2 (
    and2_out, // Output
    c,        // Input 1
    d         // Input 2
);

// Step 3c: Implement the OR gate using positional connections
// Fix: Use positional connections instead of named connections
or or_gate (
    out,      // Output
    and1_out, // Input 1
    and2_out  // Input 2
);

// Step 3d: Implement the NOT gate using positional connections
// Fix: Use positional connections instead of named connections
not not_gate (
    out_n,    // Output
    out       // Input
);

endmodule