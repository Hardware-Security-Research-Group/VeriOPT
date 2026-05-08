// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input in,  // Input port: in (1-bit)
    output out  // Output port: out (1-bit)
);

    // Step 2: Implement the NOT gate logic
    // Use a simple assignment statement to invert the input signal "in" and assign it to the output signal "out"
    // Step 3: Write the Verilog code that implements the NOT gate logic using the assignment statement
    assign out = ~in;  // Invert the input signal "in" and assign it to the output signal "out"

endmodule