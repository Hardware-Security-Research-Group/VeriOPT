module TopModule(
    input [7:0] in, 
    output reg [2:0] pos // Fix 1: Declare pos as a reg instead of wire to allow assignment in always block
);

// Step 1: Define the module and its interface
// The module name is TopModule with input in (8 bits) and output pos (3 bits)

// Step 2: Determine the priority encoding logic
// The priority encoder should report the first (least significant) bit in the input vector that is 1

// Step 3: Implement the priority encoding logic
// Use a for loop to iterate over the bits of the input vector from least significant to most significant
// Fix 2: Simplify the code by using a for loop instead of multiple if-else statements
always @(*) begin
    // Initialize pos to 0
    pos = 3'd0;
    // Iterate over the bits of the input vector from least significant to most significant
    for (int i = 0; i < 8; i++) begin
        // Check if the current bit is 1
        if (in[i] == 1'b1) begin
            // If the current bit is 1, assign the position to pos
            pos = i; // Position is 0-indexed, so no need to add 1
            // Exit the loop since we've found the first set bit
            break;
        end
    end
end

// Step 4: Handle the case where the input vector has no bits that are high
// This is already handled in the above code, as pos will remain 0 if no bits are found to be 1

// Step 5: Implement the output logic
// The output logic is already implemented in the above code

// Step 6: Consider using a more efficient implementation
// The for loop implementation is more efficient than the original if-else statements

endmodule