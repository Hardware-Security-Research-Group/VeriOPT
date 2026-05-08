module multi_8bit(
    input [7:0] A,
    input [7:0] B,
    output [15:0] product
);

// Step 1: Declare the module and its ports
// Already declared above

// Step 2: Initialize variables and registers
reg [15:0] product_reg; // Initialize a 16-bit register product_reg to store the final product
reg [7:0] temp_A; // Initialize an 8-bit register temp_A to store the multiplicand A during the multiplication process
reg [7:0] i; // Initialize a 7-bit register i to serve as a counter for iterating through each bit of the multiplier B

// Step 3: Perform multiplication using shift-and-add method
always @(*) begin
    // Initialize product_reg to 0
    product_reg = 0;
    // Iterate through each bit of the multiplier B using the counter i
    for (i = 0; i < 8; i = i + 1) begin
        // For each bit that is set (1), add the multiplicand A (shifted left by i positions) to the product_reg
        if (B[i] == 1) begin
            product_reg = product_reg + (A << i);
        end
    end
end

// Step 4: Update the product and repeat the process
// Not needed as we are using a combinational loop

// Step 5: Output the final product
assign product = product_reg; // Assign the final value of the product_reg register to the output port product

endmodule