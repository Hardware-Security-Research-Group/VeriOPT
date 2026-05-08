// Step 1: Define the module and ports
// Define the module name as TopModule
module TopModule(
    // Declare the input ports in1 and in2 as 1-bit signals
    input in1,
    input in2,
    // Declare the output port out as a 1-bit signal
    output out
);

// Step 2: Implement the NOR gate logic
// Use a logical NOR operation to assign the output out based on the inputs in1 and in2
// The NOR operation can be implemented using the ~ (NOT) and | (OR) operators
always @(*) begin
    // Step 3: Write the Verilog code for the NOR gate
    // Assign the output out based on the NOR operation of in1 and in2
    out = ~(in1 | in2); // NOR operation
end

// Step 4: Finalize the module
// Ensure the module name is TopModule and the ports are correctly defined
// Verify that the NOR gate logic is correctly implemented
endmodule