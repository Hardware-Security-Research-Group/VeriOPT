module TopModule(
    input [7:0] in,
    output [2:0] pos
);

    // Step 1: Declare the module TopModule with the specified input and output ports
    // (Already done in the module declaration)

    // Step 2: Initialize variables to store the position of the first '1' bit
    reg [2:0] position;

    // Step 3: Check for '1' bits in the input vector
    always @(*) begin
        // Initialize position to 0
        position = 3'd0;
        
        // Step 4: Iterate through each bit in the input vector from the least significant bit (LSB) to the most significant bit (MSB)
        for (int i = 0; i < 8; i++) begin
            // Step 5: Check if the current bit is '1'
            if (in[i] == 1'b1) begin
                // Step 6: Update position and break out of the loop
                // Update position variable with the current bit position (0-indexed)
                position = i;
                // Break out of the iteration loop since we only need the first '1' bit
                break;
            end
        end
    end

    // Step 7: Assign output port pos with the position of the first '1' bit
    assign pos = position;

endmodule