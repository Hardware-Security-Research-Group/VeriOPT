module TopModule(
    input in1, // Step 1: Define the input port in1
    input in2, // Step 1: Define the input port in2
    output out // Step 1: Define the output port out
);

    // Step 2: Implement the NOR logic
    // The NOR gate outputs 1 only if both inputs are 0
    // We use the ~ operator (NOT) with the | operator (OR) to achieve this
    
    // Step 3: Assign the output
    // Assign the result of the NOR operation to the output port out
    assign out = ~(in1 | in2); // Implementing the NOR gate logic and assigning it to out

endmodule