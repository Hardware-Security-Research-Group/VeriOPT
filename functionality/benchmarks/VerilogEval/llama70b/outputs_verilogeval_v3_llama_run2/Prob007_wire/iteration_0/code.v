// Step 1: Define the module interface
// Define the module TopModule with the specified interface
module TopModule(
    // input port in
    input in,
    // output port out
    output out
);

    // Step 2: Determine the module behavior
    // Since the module should behave like a wire, the output out should be directly connected to the input in
    // This means that the module will simply pass the input signal to the output without any modification

    // Step 3: Write the module declaration
    // The module declaration is already written in Step 1

    // Step 4: Implement the wire-like behavior
    // Implement the wire-like behavior by assigning the input in to the output out using a continuous assignment statement
    assign out = in;  // Continuous assignment statement to assign in to out

endmodule