// Step 1: Declare the module
module TopModule (
    // Define the input and output ports according to the problem statement
    input in, 
    output out
);

// Step 2: Implement the NOT gate logic
// The NOT gate logic is a simple inversion of the input signal
// Use a continuous assignment statement to assign the inverted value of the input signal to the output signal
assign out = ~in; // Invert the input signal and assign it to the output signal

// Step 3: No additional implementation needed, the above assign statement is sufficient

endmodule