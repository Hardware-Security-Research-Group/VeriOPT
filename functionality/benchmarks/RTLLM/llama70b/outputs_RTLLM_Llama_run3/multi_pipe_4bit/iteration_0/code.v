// Step 1: Module Declaration
module multi_pipe_4bit #(
    parameter size = 4
)(
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output [2*size-1:0] mul_out
);

// Step 2: Extension of Input Signals
// Extend the input signals mul_a and mul_b by adding size number of zero bits at the most significant bit positions
wire [2*size-1:0] mul_a_ext;
assign mul_a_ext = { {size{1'b0}}, mul_a };

wire [2*size-1:0] mul_b_ext;
assign mul_b_ext = { {size{1'b0}}, mul_b };

// Step 3: Multiplication Operation
// Use a generate block to perform multiplication for each bit position of the multiplier (mul_b)
reg [2*size-1:0] partial_product [size-1:0];

// Step 4: Add of Partial Products
// Use registers to store the intermediate sum values
reg [2*size-1:0] reg1;
reg [2*size-1:0] reg2;

// Step 5: Final Product Calculation
// On the positive edge of the clock signal (clk) or the falling edge of the reset signal (rst_n), calculate the final product
reg [2*size-1:0] mul_out_reg;

// Step 6: Register Declaration
// Declare registers to store the intermediate sum values and the final product
always @(posedge clk or negedge rst_n) begin
    // Step 7: Generate Block
    // Use a generate block to instantiate the multiplication operation for each bit position of the multiplier (mul_b)
    if (!rst_n) begin
        // Step 8: Reset Condition
        // If the reset signal (rst_n) is low, indicating a reset condition, set the registers to 0
        reg1 <= 'd0;
        reg2 <= 'd0;
        mul_out_reg <= 'd0;
        for (int i = 0; i < size; i++) begin
            partial_product[i] <= 'd0;
        end
    end else begin
        // Step 9: Multiplication Operation
        // For each bit position i from 0 to size-1, calculate the partial product
        for (int i = 0; i < size; i++) begin
            if (mul_b[i]) begin
                // If the corresponding bit in the multiplier is 1, left-shift the multiplicand by i positions
                partial_product[i] <= mul_a_ext << i;
            end else begin
                // If the corresponding bit in the multiplier is 0, set the partial product to 0
                partial_product[i] <= 'd0;
            end
        end
        
        // Step 10: Add of Partial Products
        // On the positive edge of the clock signal (clk) or the falling edge of the reset signal (rst_n), perform add operations
        reg1 <= 'd0;
        for (int i = 0; i < size; i++) begin
            reg1 <= reg1 + partial_product[i];
        end
        
        // Step 11: Final Product Calculation
        // On the positive edge of the clock signal (clk) or the falling edge of the reset signal (rst_n), calculate the final product
        reg2 <= reg1;
        mul_out_reg <= reg2;
    end
end

// Step 12: Final Product Assignment
// Assign the final product to the output port mul_out
assign mul_out = mul_out_reg;

endmodule