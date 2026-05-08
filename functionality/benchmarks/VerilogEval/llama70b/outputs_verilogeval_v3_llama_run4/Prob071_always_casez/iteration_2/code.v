// Define the module TopModule with the correct input and output ports
module TopModule(
    input [7:0] in,
    output reg [2:0] pos
);

// Implement the priority encoder logic using a for loop
// Fix: Use a loop to iterate through the bits of the input vector and report the position of the first 1
always @(*) begin
    // Initialize pos to 0
    pos = 3'd0;
    
    // Use a for loop to iterate through the bits of the input vector
    // Fix: Start the loop from the least significant bit (0) to the most significant bit (7)
    for (int i = 0; i < 8; i++) begin
        // Check if the current bit is 1
        if (in[i]) begin
            // If the current bit is 1, assign its position to pos and break out of the loop
            pos = i;
            break;
        end
    end
end

endmodule