module multi_pipe_4bit #(
    parameter size = 4
)(
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output reg [2*size-1:0] mul_out
);

// Step 1: Module Declaration
// Declaring the module with the specified input and output ports
// and defining the parameter size

// Step 2: Input Signal Extension
// Extending the input signals mul_a and mul_b by adding "size" number of zero bits at the most significant bit positions
wire [2*size-1:0] mul_a_ext;
wire [2*size-1:0] mul_b_ext;
assign mul_a_ext = { {size{1'b0}}, mul_a }; // Extending mul_a
assign mul_b_ext = { {size{1'b0}}, mul_b }; // Extending mul_b

// Step 3: Partial Product Generation
// Using a for loop to generate the partial products
// FIX: Replaced generate block with a for loop to avoid using runtime expressions as parameters
reg [2*size-1:0] partial_product [size];
always @(*) begin // FIX: Changed to always @(*) to ensure combinatorial logic
    // This block is combinatorial, and should be re-evaluated whenever mul_a or mul_b changes
    for (int i = 0; i < size; i++) begin
        // For each bit position i from 0 to size-1, calculate the partial product as follows:
        // If the corresponding bit in the multiplier is 1, left-shift the multiplicand by i positions
        // If the corresponding bit in the multiplier is 0, set the partial product to 0 ('d0)
        if (mul_b[i]) begin
            partial_product[i] = { {size{1'b0}}, mul_a } << i; // Left-shifting mul_a
        end else begin
            partial_product[i] = 'd0; // Setting partial product to 0
        end
    end
end

// Step 4: Add of Partial Products
// Using registers to store the intermediate sum values
reg [2*size-1:0] sum [size-1:0];
reg [2*size-1:0] temp_sum;
reg [2*size-1:0] temp_sum2;
reg [2*size-1:0] temp_sum3; // FIX: Added temp_sum3 to handle pipeline delay
always @(posedge clk or negedge rst_n) begin
    // If the reset signal (rst_n) is low, indicating a reset condition, set the registers to 0
    if (!rst_n) begin
        for (int i = 0; i < size; i++) begin
            sum[i] <= 'd0; // Resetting sum registers
        end
        temp_sum <= 'd0; // Resetting temp_sum register
        temp_sum2 <= 'd0; // Resetting temp_sum2 register
        temp_sum3 <= 'd0; // Resetting temp_sum3 register
    end else begin
        // If the reset signal (rst_n) is high, update the registers with the sum of the corresponding partial products
        sum[0] <= partial_product[0];
        for (int i = 1; i < size; i++) begin
            sum[i] <= sum[i-1] + partial_product[i];
        end
        temp_sum <= sum[size-1]; // Update temp_sum with the final sum
        temp_sum2 <= temp_sum; // Update temp_sum2 with temp_sum to handle pipeline delay
        temp_sum3 <= temp_sum2; // FIX: Update temp_sum3 with temp_sum2 to handle pipeline delay
    end
end

// Step 5: Final Product Calculation
// Calculating the final product by summing the elements of the sum array
always @(posedge clk or negedge rst_n) begin
    // If the reset signal (rst_n) is low, indicating a reset condition, set the product output (mul_out) to 0
    if (!rst_n) begin
        mul_out <= 'd0; // Resetting mul_out
    end else begin
        // If the reset signal (rst_n) is high, update the product output (mul_out) with the sum of registers
        mul_out <= temp_sum3; // FIX: Update mul_out with temp_sum3 to handle pipeline delay
    end
end

endmodule