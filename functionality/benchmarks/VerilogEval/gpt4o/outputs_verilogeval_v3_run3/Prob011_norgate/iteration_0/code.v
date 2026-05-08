// Step 1: Define the Module
module TopModule(
    input a,   // Input port a
    input b,   // Input port b
    output out // Output port out
);

// Step 2: Implement the NOR Logic
// Use the NOR operator to compute the output
assign out = ~(a | b);

endmodule // Step 3: End the Module Declaration