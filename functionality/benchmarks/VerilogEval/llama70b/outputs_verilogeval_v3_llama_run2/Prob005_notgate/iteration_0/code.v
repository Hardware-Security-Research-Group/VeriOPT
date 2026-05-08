module TopModule(
    input in, // Step 1: Define the input port 'in'
    output out // Step 1: Define the output port 'out'
);
    // Step 2: Implement the NOT gate logic
    // The NOT gate logic is implemented using the bitwise NOT operator (~)
    // This operator inverts the input signal 'in' and assigns it to 'out'
    assign out = ~in; // Step 3: Write the Verilog code to implement the NOT gate logic
endmodule