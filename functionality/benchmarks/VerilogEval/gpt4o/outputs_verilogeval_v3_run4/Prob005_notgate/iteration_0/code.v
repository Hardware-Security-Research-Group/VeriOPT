// Step 1: Module Declaration
module TopModule (
    input  in,   // Input port declaration
    output out   // Output port declaration
);

// Step 2: Internal Logic
// Implement NOT gate logic
assign out = ~in; // Inverts the input and assigns it to the output

// Step 3: End the Module
endmodule