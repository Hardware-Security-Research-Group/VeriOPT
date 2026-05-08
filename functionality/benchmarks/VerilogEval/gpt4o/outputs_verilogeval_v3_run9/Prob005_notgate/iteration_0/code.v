// Step 1: Module Declaration
module TopModule (
    input in,     // Input port
    output out    // Output port
);

// Step 2: Logic Implementation
// Implementing NOT gate logic: out = NOT in
assign out = ~in;

endmodule