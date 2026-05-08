// Step 1: Define the Wallace Tree Multiplier Architecture
module wallace_tree_mult #(
    parameter WIDTH = 16,
    parameter PIPELINED = 1
) (
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input valid_in,
    output [2*WIDTH-1:0] product,
    output valid_out,
    output done
);

// Step 2: Implement Partial Product Generation
reg [WIDTH-1:0] partial_products [WIDTH-1:0];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize partial products
        for (int i = 0; i < WIDTH; i++) begin
            partial_products[i] <= 'd0;
        end
    end else begin
        // Generate partial products
        for (int i = 0; i < WIDTH; i++) begin
            partial_products[i] <= (a[i] ? b : 'd0);
        end
    end
end

// Step 3: Implement Carry-Save Adder (CSA) Tree
// Fix: Declare sum and carry as reg instead of wire
reg [WIDTH-1:0] sum [WIDTH-1:0];
reg [WIDTH-1:0] carry [WIDTH-1:0];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize sum and carry
        for (int i = 0; i < WIDTH; i++) begin
            sum[i] <= 'd0;
            carry[i] <= 'd0;
        end
    end else begin
        // Implement CSA tree
        for (int i = 0; i < WIDTH; i++) begin
            if (i == 0) begin
                sum[i] <= partial_products[i];
                carry[i] <= 'd0;
            end else begin
                sum[i] <= partial_products[i] + carry[i-1];
                carry[i] <= partial_products[i] & carry[i-1];
            end
        end
    end
end

// Step 4: Implement Pipelining
reg [WIDTH-1:0] pipeline_sum [WIDTH-1:0];
reg [WIDTH-1:0] pipeline_carry [WIDTH-1:0];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize pipeline registers
        for (int i = 0; i < WIDTH; i++) begin
            pipeline_sum[i] <= 'd0;
            pipeline_carry[i] <= 'd0;
        end
    end else begin
        // Implement pipeline registers
        for (int i = 0; i < WIDTH; i++) begin
            pipeline_sum[i] <= sum[i];
            pipeline_carry[i] <= carry[i];
        end
    end
end

// Step 5: Implement Final Carry-Propagate Adder (CPA)
// Fix: Declare product_wire as reg instead of wire
reg [2*WIDTH-1:0] product_wire;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize product
        product_wire <= 'd0;
    end else begin
        // Implement final CPA
        product_wire <= pipeline_sum[WIDTH-1] + pipeline_carry[WIDTH-1];
    end
end

// Step 6: Implement Output Valid and Done Signals
reg valid_out_reg;
reg done_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize output valid and done signals
        valid_out_reg <= 1'b0;
        done_reg <= 1'b0;
    end else begin
        // Implement output valid and done signals
        valid_out_reg <= valid_in;
        done_reg <= valid_in;
    end
end

// Step 7: Implement Parameterization and Optional Features
// No optional features implemented

// Output assignments
assign product = product_wire;
assign valid_out = valid_out_reg;
assign done = done_reg;

endmodule

// Helper module: full adder
module full_adder(a, b, c, sum, carry);
    input a, b, c;
    output sum, carry;
    assign sum = a ^ b ^ c;
    assign carry = (a & b) | (a & c) | (b & c);
endmodule

// Helper module: half adder
module half_adder(a, b, sum, carry);
    input a, b;
    output sum, carry;
    assign sum = a ^ b;
    assign carry = a & b;
endmodule