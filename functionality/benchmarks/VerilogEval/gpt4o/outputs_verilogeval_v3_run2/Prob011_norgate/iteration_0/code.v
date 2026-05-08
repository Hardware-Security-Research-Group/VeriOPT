// Step 1: Module Declaration
module TopModule (
    input a,     // Input port 'a'
    input b,     // Input port 'b'
    output out   // Output port 'out'
);

// Step 2: Logic Implementation
// Implementing NOR gate logic
assign out = ~(a | b);  // Perform NOR operation on inputs 'a' and 'b' and assign to 'out'

endmodule