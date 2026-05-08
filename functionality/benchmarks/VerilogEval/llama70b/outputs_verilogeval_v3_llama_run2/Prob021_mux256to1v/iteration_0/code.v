module TopModule(
    input  [1023:0] in,  // Step 1: Define the input port in (1024 bits)
    input  [7:0] sel,    // Step 1: Define the input port sel (8 bits)
    output [3:0] out      // Step 1: Define the output port out (4 bits)
);

// Step 2: Determine the multiplexer selection logic
// We will use the sel input to select the corresponding 4-bit input from the in vector
// Since each sel value corresponds to a specific 4-bit input, we can use the sel value to calculate the starting index of the selected 4-bit input within the in vector

// Step 3: Implement the multiplexer logic
// We will use bit manipulation to extract the selected 4-bit input from the in vector
// The starting index of the selected 4-bit input is calculated as sel * 4
// We will use this index to extract the selected 4-bit input from the in vector
always @(*)
begin
    // Step 4: Assign the selected input to the output
    // We will assign the selected 4-bit input to the out output port
    // The selected 4-bit input is extracted from the in vector using the calculated starting index
    out = in[(sel * 4) + 3:(sel * 4)];
end

// Step 5: Handle edge cases
// We do not need to explicitly handle edge cases, as the Verilog language will handle them implicitly
// For example, if the sel input is greater than 255, the expression (sel * 4) will exceed the bounds of the in vector
// In this case, the Verilog language will implicitly truncate the expression to the bounds of the in vector

endmodule