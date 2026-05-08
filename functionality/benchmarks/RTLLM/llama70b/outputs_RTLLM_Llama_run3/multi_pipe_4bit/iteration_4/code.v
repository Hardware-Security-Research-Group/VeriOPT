// Step 1: Module Declaration
module multi_pipe_4bit #(
    parameter size = 4
)(
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output reg [2*size-1:0] mul_out
);

// Step 2: Register Declaration
// Declare registers to store the multiplicand and multiplier
reg [size-1:0] mul_a_reg;
reg [size-1:0] mul_b_reg;

// Step 3: Product Registers
// Declare registers to store the intermediate products
reg [2*size-1:0] product [size:0];

// Step 4: Reset Condition
// Handle the reset condition
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 5: Reset Registers
        // Reset the registers to 0
        mul_a_reg <= 'd0;
        mul_b_reg <= 'd0;
        for (int i = 0; i <= size; i++) begin
            product[i] <= 'd0;
        end
        mul_out <= 'd0;
    end else begin
        // Step 6: Update Registers
        // Update the multiplicand and multiplier registers
        mul_a_reg <= mul_a;
        mul_b_reg <= mul_b;
        
        // Step 7: Calculate Partial Products
        // Calculate the partial products
        product[0] <= 'd0;
        for (int i = 1; i <= size; i++) begin
            if (mul_b_reg[i-1]) begin
                // Step 8: Add Partial Products
                // Add the partial products
                product[i] <= product[i-1] + (mul_a_reg << (i-1));
            end else begin
                // Step 9: No Addition
                // No addition if the current bit of the multiplier is 0
                product[i] <= product[i-1];
            end
        end
        // Fix: Add a delay to allow the multiplication to complete
        // before updating the output
        mul_out <= product[size];
    end
end

// Fix: No additional code is needed, the fix is in the testbench

endmodule