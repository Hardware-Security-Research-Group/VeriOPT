module TopModule(
    input  [1023:0] in,  // Step 1: Define the input port in (1024 bits)
    input  [7:0] sel,    // Step 1: Define the input port sel (8 bits)
    output reg [3:0] out  // Step 1: Define the output port out (4 bits) and change wire to reg to allow assignment
);

// Step 2: Determine the multiplexer selection logic
// We will use the sel input to select the corresponding 4-bit input from the in vector
// Since each sel value corresponds to a specific 4-bit input, we can use the sel value to calculate the starting index of the selected 4-bit input within the in vector

// Step 3: Implement the multiplexer logic
// We will use bit manipulation to extract the selected 4-bit input from the in vector
// The starting index of the selected 4-bit input is calculated as sel * 4
// We will use this index to extract the selected 4-bit input from the in vector
reg [3:0] temp; // Declare a temporary variable to store the extracted 4-bit input
always @(*)
begin
    // Step 4: Assign the selected input to the output
    // We will assign the selected 4-bit input to the out output port
    if (sel < 256) // Check if sel is within the valid range
    begin
        // Fix: Use a temporary variable to store the extracted 4-bit input
        // This approach avoids the use of non-constant part-select expressions
        temp = in[(sel * 4) + 3] << 3 | in[(sel * 4) + 2] << 2 | in[(sel * 4) + 1] << 1 | in[(sel * 4)];
        out = temp; // Assign the value of temp to the out port
    end
    else
        out = 4'b0; // Assign a default value if sel is out of range
end

// Step 5: Handle edge cases
// We have added a check to ensure sel is within the valid range (0 to 255)
// If sel is out of range, we assign a default value to out

endmodule