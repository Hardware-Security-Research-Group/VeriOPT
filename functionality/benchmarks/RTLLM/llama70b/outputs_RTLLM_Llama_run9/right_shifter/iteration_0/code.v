module right_shifter(
    input clk,
    input d,
    output reg [7:0] q
);

// Step 2: Declare and Initialize the Register
initial q = 8'd0; // Initialize q to 0

// Step 1: Define the Module (already done in the module declaration)

// Step 3, 4, and 5: Implement the Right Shift Operation and Insert the New Input Bit, Synchronized with the Clock
always @(posedge clk) begin
    // Step 3: Right Shift Operation and Step 4: Insert the New Input Bit into the Most Significant Position
    // The expression {d, q[7:1]} shifts the contents of q one bit to the right and inserts d into the most significant position
    q <= {d, q[7:1]}; // Perform right shift operation and insert new input bit
end

endmodule