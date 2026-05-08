// Step 1: Module Declaration
module TopModule (
    input in,    // Step 2: Declare input port
    output out   // Step 2: Declare output port
);

// Step 3: Logic Implementation
// Implement the NOT gate logic by assigning the negation of 'in' to 'out'
assign out = ~in;

endmodule