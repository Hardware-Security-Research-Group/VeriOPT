// Step 1: Define the Module and Parameters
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

// Step 2: Generate Partial Products
// Fix: Initialize partial_products array to zero during reset
reg [WIDTH-1:0] partial_products [WIDTH-1:0];
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Fix: Reset partial_products array to zero
        for (int i = 0; i < WIDTH; i++) begin
            partial_products[i] <= 0;
        end
    end else begin
        // Generate all partial products of the two operands a and b
        for (int i = 0; i < WIDTH; i++) begin
            partial_products[i] <= (a >> i) & (b << i);
        end
    end
end

// Step 3: Implement Carry-Save Adder (CSA) Tree
// Define a helper module for the CSA
module csa (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [WIDTH-1:0] c,
    output [WIDTH-1:0] sum,
    output [WIDTH-1:0] carry
);
    assign sum = a ^ b ^ c;
    assign carry = (a & b) | (a & c) | (b & c);
endmodule

// Implement the CSA tree
reg [WIDTH-1:0] cs_sum [WIDTH-1:0];
reg [WIDTH-1:0] cs_carry [WIDTH-1:0];
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Fix: Reset cs_sum and cs_carry arrays to zero
        for (int i = 0; i < WIDTH; i++) begin
            cs_sum[i] <= 0;
            cs_carry[i] <= 0;
        end
    end else begin
        cs_sum[0] <= partial_products[0];
        cs_carry[0] <= 0;
        for (int i = 1; i < WIDTH; i++) begin
            // Fix: Use CSA module to compute sum and carry
            csa csa_i (
                .a(cs_sum[i-1]),
                .b(partial_products[i]),
                .c(cs_carry[i-1]),
                .sum(cs_sum[i]),
                .carry(cs_carry[i])
            );
        end
    end
end

// Step 4: Implement Pipelining
// Fix: Initialize pipe_cs_sum and pipe_cs_carry arrays to zero during reset
reg [WIDTH-1:0] pipe_cs_sum [WIDTH-1:0];
reg [WIDTH-1:0] pipe_cs_carry [WIDTH-1:0];
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Fix: Reset pipe_cs_sum and pipe_cs_carry arrays to zero
        for (int i = 0; i < WIDTH; i++) begin
            pipe_cs_sum[i] <= 0;
            pipe_cs_carry[i] <= 0;
        end
    end else begin
        // Pipeline the CSA tree output
        for (int i = 0; i < WIDTH; i++) begin
            pipe_cs_sum[i] <= cs_sum[i];
            pipe_cs_carry[i] <= cs_carry[i];
        end
    end
end

// Step 5: Implement Final Carry-Propagate Adder (CPA)
// Fix: Use CPA module to compute final product
module cpa (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output [WIDTH-1:0] sum
);
    assign sum = a + b;
endmodule

reg [2*WIDTH-1:0] final_product;
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Fix: Reset final_product to zero
        final_product <= 0;
    end else begin
        // Fix: Use CPA module to compute final product
        cpa cpa_i (
            .a(pipe_cs_sum[WIDTH-1]),
            .b(pipe_cs_carry[WIDTH-1]),
            .sum(final_product[WIDTH-1:0])
        );
        final_product[2*WIDTH-1:WIDTH] <= final_product[WIDTH-1:0];
    end
end

// Step 6: Implement Output Logic
// Fix: Use valid_in to control output
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Fix: Reset output signals to zero
        product <= 0;
        valid_out <= 0;
        done <= 0;
    end else begin
        // Fix: Use valid_in to control output
        product <= final_product;
        valid_out <= valid_in;
        done <= valid_in;
    end
end

endmodule