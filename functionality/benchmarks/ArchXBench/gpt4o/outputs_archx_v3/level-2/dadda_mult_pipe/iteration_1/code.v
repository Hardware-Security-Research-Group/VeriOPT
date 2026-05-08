// Step 1: Define the Module and Parameters
module dadda_mult #(
    parameter WIDTH = 16,
    parameter PIPELINED = 1
) (
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input valid_in,
    output reg [2*WIDTH-1:0] product, // Changed from wire to reg
    output reg valid_out, // Changed from wire to reg
    output reg done // Changed from wire to reg
);

// Step 2: Generate Partial Products
reg [WIDTH-1:0] partial_products [WIDTH-1:0];
integer i;
always @(*) begin
    // Generate all partial products of the two operands a and b
    for (i = 0; i < WIDTH; i++) begin
        partial_products[i] = (a & (b >> i));
    end
end

// Step 3: Implement Dadda Reduction Tree
reg [WIDTH-1:0] reduction_tree [WIDTH-1:0];
integer j;
always @(*) begin
    // Implement the Dadda reduction tree using carry-save adders (CSAs)
    reduction_tree[0] = partial_products[0];
    for (j = 1; j < WIDTH; j++) begin
        // Use a ripple-carry adder to add the partial products
        reduction_tree[j] = reduction_tree[j-1] + partial_products[j];
    end
end

// Step 4: Insert Pipeline Registers
reg [WIDTH-1:0] pipeline_registers [WIDTH-1:0];
integer k;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the pipeline registers
        for (k = 0; k < WIDTH; k++) begin
            pipeline_registers[k] <= 0;
        end
    end else begin
        // Insert pipeline registers between the reduction stages
        for (k = 0; k < WIDTH; k++) begin
            pipeline_registers[k] <= reduction_tree[k];
        end
    end
end

// Step 5: Implement Final Carry-Propagate Adder (CPA)
reg [2*WIDTH-1:0] final_product;
always @(*) begin
    // Implement a final carry-propagate adder (CPA) to sum the final two rows
    final_product = 0;
    for (i = 0; i < WIDTH; i++) begin
        final_product = final_product + (pipeline_registers[i] << i);
    end
end

// Step 6: Implement Output Logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the output signals
        product <= 0;
        valid_out <= 0;
        done <= 0;
    end else if (valid_in) begin
        // Implement the output logic to generate the final product and valid output signal
        product <= final_product;
        valid_out <= 1'b1;
        done <= 1'b1;
    end else begin
        product <= product;
        valid_out <= 1'b0;
        done <= 1'b0;
    end
end

// Step 7: Handle Reset and Valid Input
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the pipeline registers and output signals on the active-high reset signal
        for (k = 0; k < WIDTH; k++) begin
            pipeline_registers[k] <= 0;
        end
        product <= 0;
        valid_out <= 0;
        done <= 0;
    end else if (valid_in) begin
        // Handle the input valid signal to ensure that the pipeline is filled correctly
        for (k = 0; k < WIDTH; k++) begin
            pipeline_registers[k] <= reduction_tree[k];
        end
    end
end

// Step 8: Parameterize the Design
// The design is already parameterized using the WIDTH parameter

endmodule