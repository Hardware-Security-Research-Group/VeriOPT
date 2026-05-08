module TopModule(
    input  [7:0] in,
    output [2:0] pos
);

// Step 1: Define the module interface
// The module interface is defined above with the specified input and output ports
// Define named constants or parameters to make the code more readable and maintainable
parameter INPUT_WIDTH = 8;
parameter OUTPUT_WIDTH = 3;

// Step 2: Determine the priority encoding logic
// The priority encoder should report the first (least significant) bit in the input vector that is 1
// Define a named constant to represent the least significant bit position
parameter LSB_POSITION = 0;

// Step 3: Implement the priority encoding logic
// Use a case statement or a series of if-else statements to check each bit of the input vector
// Use a loop to make the code more efficient and scalable
// Initialize the output to 0
reg [OUTPUT_WIDTH-1:0] pos_reg;
always @(*) begin
    pos_reg = 3'd0; // Initialize the output to 0
    // Step 3a: Check if the input vector is all zeros
    if (in == 8'd0) begin
        pos_reg = 3'd0; // If the input vector is all zeros, output 0
    end else begin
        // Step 3b: Loop through each bit of the input vector
        integer i;
        for (i = LSB_POSITION; i < INPUT_WIDTH; i = i + 1) begin
            // Check if the current bit is 1
            if (in[i] == 1'd1) begin
                // If the current bit is 1, output the current position
                pos_reg = 3'd(i);
                break; // Exit the loop since we found the first 1
            end
        end
    end
end

// Step 4: Handle the output encoding
// The output encoding is handled above in the loop
// Add comments to explain the encoding scheme
// The output is encoded as the position of the first 1 in the input vector
// The position is 0-based, starting from the least significant bit
assign pos = pos_reg;

// Step 5: Add any necessary reset or initialization logic
// No reset or initialization logic is necessary for this module
// However, we explicitly include a comment to indicate that this step has been considered and intentionally omitted
// No reset or initialization logic is required since the module is a combinational logic circuit
// Step 5a: Confirm that no reset or initialization logic is required
// The module does not require any reset or initialization logic, as it is a simple combinational logic circuit

endmodule