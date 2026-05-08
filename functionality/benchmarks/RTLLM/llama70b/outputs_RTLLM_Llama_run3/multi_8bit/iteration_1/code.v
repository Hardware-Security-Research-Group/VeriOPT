// Step 1: Module Declaration
module multi_8bit(
    input [7:0] A, // Input port representing the multiplicand (8 bits)
    input [7:0] B, // Input port representing the multiplier (8 bits)
    // Fix: Changed output port type from wire to reg
    output reg [15:0] product // Output port representing the product of A and B (16 bits)
);

// Step 2: Internal Registers and Wires
// Declare internal registers to store the product and multiplicand during the multiplication process
reg [15:0] temp_product; // Internal register to store the product during the multiplication process
reg [7:0] temp_A; // Internal register to store the multiplicand during the multiplication process

// Step 3: Parameter and Variable Declaration
// Declare parameters for the width of the input operands (8 bits)
parameter WIDTH = 8;

// Step 4: Initialization
// Initialize product to zero
// This is done inside the always block to ensure it happens on every change of A or B

// Step 5: Multiplication Loop
// Iterate through each bit of the multiplier
always @(A or B) begin
    // Step 6: Initialization
    // Initialize product to zero
    temp_product = 16'd0; // Initialize product to zero
    temp_A = A; // Initialize multiplicand
    
    // Step 7: Multiplication Loop
    // Iterate through each bit of the multiplier
    for (int i = 0; i < WIDTH; i++) begin
        // Step 8: Shifting and Addition
        // Check if the current bit is set
        if (B[i]) begin // Check if the current bit is set
            // Add multiplicand to product at the corresponding shifted position
            temp_product = temp_product + (temp_A << i); // Add multiplicand to product at the corresponding shifted position
        end
        // Shift multiplicand left by one bit
        temp_A = temp_A << 1; // Shift multiplicand left by one bit
    end
    
    // Step 9: Product Update
    // Assign final product to output port
    // Fix: Assigning the final product to the output port product, which is now a reg type
    product = temp_product; // Assign final product to output port
end

// Step 10: Loop Control
// The loop control is implicit in the for loop statement
// The loop iterates through each bit of the multiplier

// Step 11: Output Assignment
// The output assignment is done explicitly in the always block
// The final product is assigned to the output port product

endmodule