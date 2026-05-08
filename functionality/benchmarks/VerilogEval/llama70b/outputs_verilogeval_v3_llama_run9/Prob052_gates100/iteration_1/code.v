module TopModule(
    input [99:0] in,
    output reg out_and, // Fix 1: Changed from wire to reg to make it a valid l-value
    output reg out_or,  // Fix 2: Changed from wire to reg to make it a valid l-value
    output reg out_xor   // Fix 3: Changed from wire to reg to make it a valid l-value
);

// Step 1: Module Declaration
// Declare the module TopModule with the specified input and output ports
// Input port: in (100 bits)
// Output ports: out_and, out_or, out_xor

// Step 2: AND Gate Implementation
// Implement a 100-input AND gate to generate the out_and output
// Use a loop to iterate over the 100 input bits and perform a bitwise AND operation
reg and_result;
// Step 3: OR Gate Implementation
// Implement a 100-input OR gate to generate the out_or output
// Use a loop to iterate over the 100 input bits and perform a bitwise OR operation
reg or_result;
// Step 4: XOR Gate Implementation
// Implement a 100-input XOR gate to generate the out_xor output
// Use a loop to iterate over the 100 input bits and perform a bitwise XOR operation
reg xor_result;

// Fix 4: Combined the three always blocks into a single always block
// to simplify the code and reduce the risk of timing issues
always @(*) begin
    // Step 2.1: Initialize a variable to store the result of the AND gate
    and_result = 1'b1;
    // Step 2.2: Iterate over the 100 input bits and perform a bitwise AND operation
    for (int i = 0; i < 100; i++) begin
        and_result = and_result & in[i];
    end
    // Step 2.3: Assign the result of the AND gate to the out_and output port
    out_and = and_result;

    // Step 3.1: Initialize a variable to store the result of the OR gate
    or_result = 1'b0;
    // Step 3.2: Iterate over the 100 input bits and perform a bitwise OR operation
    for (int i = 0; i < 100; i++) begin
        or_result = or_result | in[i];
    end
    // Step 3.3: Assign the result of the OR gate to the out_or output port
    out_or = or_result;

    // Step 4.1: Initialize a variable to store the result of the XOR gate
    xor_result = 1'b0;
    // Step 4.2: Iterate over the 100 input bits and perform a bitwise XOR operation
    for (int i = 0; i < 100; i++) begin
        xor_result = xor_result ^ in[i];
    end
    // Step 4.3: Assign the result of the XOR gate to the out_xor output port
    out_xor = xor_result;
end

endmodule