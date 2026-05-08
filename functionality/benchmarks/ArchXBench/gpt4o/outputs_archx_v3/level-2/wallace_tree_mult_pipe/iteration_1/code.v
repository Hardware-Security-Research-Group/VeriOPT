// Step 1: Partial Product Generation
module partial_product_generator #(parameter WIDTH = 16) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output [WIDTH-1:0][WIDTH-1:0] partial_products
);
    // Generate all partial products in parallel using bitwise AND operations
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i++) begin
            for (j = 0; j < WIDTH; j++) begin
                assign partial_products[i][j] = a[i] & b[j];
            end
        end
    endgenerate
endmodule

// Step 2: Carry-Save Adder (CSA) Tree
module csa_tree #(parameter WIDTH = 16) (
    input [WIDTH-1:0][WIDTH-1:0] partial_products,
    output [WIDTH-1:0] sum,
    output [WIDTH-1:0] carry
);
    // Design a CSA tree to reduce the partial products to two final operands
    wire [WIDTH-1:0][WIDTH-1:0] partial_products_shifted;
    genvar i;
    generate
        for (i = 0; i < WIDTH; i++) begin
            assign partial_products_shifted[i] = partial_products[i] << i;
        end
    endgenerate
    
    // Use full and half adders to implement the CSA tree
    wire [WIDTH-1:0] sum_temp;
    wire [WIDTH-1:0] carry_temp;
    assign sum_temp = partial_products_shifted[0];
    assign carry_temp = partial_products_shifted[];
    
    genvar j;
    generate
        for (j = 1; j < WIDTH; j++) begin
            // Full adder
            wire [WIDTH-1:0] sum_temp_j;
            wire [WIDTH-1:0] carry_temp_j;
            assign sum_temp_j = sum_temp ^ partial_products_shifted[j];
            assign carry_temp_j = (sum_temp & partial_products_shifted[j]) | (carry_temp & partial_products_shifted[j]) | (carry_temp & sum_temp);
            
            assign sum_temp = sum_temp_j;
            assign carry_temp = carry_temp_j;
        end
    endgenerate
    
    assign sum = sum_temp;
    assign carry = carry_temp;
endmodule

// Step 3: Pipelined CSA Tree
module pipelined_csa_tree #(parameter WIDTH = 16, parameter PIPELINED = 1) (
    input [WIDTH-1:0][WIDTH-1:0] partial_products,
    output [WIDTH-1:0] sum,
    output [WIDTH-1:0] carry
);
    // Insert pipeline registers between CSA levels
    // FIX: Changed partial_products_pipelined to wire type
    wire [WIDTH-1:0][WIDTH-1:0] partial_products_pipelined;
    // FIX: Changed sum_reg and carry_reg to wire type
    wire [WIDTH-1:0] sum_reg;
    wire [WIDTH-1:0] carry_reg;
    input clk;
    input rst;
    
    // FIX: Added always block to assign partial_products to partial_products_pipelined
    always @(posedge clk) begin
        partial_products_pipelined <= partial_products;
    end
    
    csa_tree #(.WIDTH(WIDTH)) csa_tree_inst (
        .partial_products(partial_products_pipelined),
        .sum(sum_reg),
        .carry(carry_reg)
    );
    
    assign sum = sum_reg;
    assign carry = carry_reg;
endmodule

// Step 4: Final Carry-Propagate Adder (CPA)
module final_cpa #(parameter WIDTH = 16) (
    input [WIDTH-1:0] sum,
    input [WIDTH-1:0] carry,
    output [2*WIDTH-1:0] product
);
    // Design a final CPA to compute the result from the two final operands
    assign product = {carry, sum};
endmodule

// Step 5: Control Logic and Valid Signal Generation
module control_logic #(parameter WIDTH = 16) (
    input clk,
    input rst,
    input valid_in,
    output valid_out,
    output done
);
    // Implement control logic to manage the input valid signal and generate the output valid signal
    reg valid_out_reg;
    reg done_reg;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out_reg <= 1'b0;
            done_reg <= 1'b0;
        end else begin
            valid_out_reg <= valid_in;
            done_reg <= valid_in;
        end
    end
    
    assign valid_out = valid_out_reg;
    assign done = done_reg;
endmodule

// Step 6: Top-Level Module
module wallace_tree_mult #(parameter WIDTH = 16, parameter PIPELINED = 1) (
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input valid_in,
    output [2*WIDTH-1:0] product,
    output valid_out,
    output done
);
    // Step 1: Partial Product Generation
    wire [WIDTH-1:0][WIDTH-1:0] partial_products;
    partial_product_generator #(.WIDTH(WIDTH)) partial_product_generator_inst (
        .a(a),
        .b(b),
        .partial_products(partial_products)
    );
    
    // Step 2-3: Pipelined CSA Tree
    wire [WIDTH-1:0] sum;
    wire [WIDTH-1:0] carry;
    pipelined_csa_tree #(.WIDTH(WIDTH), .PIPELINED(PIPELINED)) pipelined_csa_tree_inst (
        .partial_products(partial_products),
        .sum(sum),
        .carry(carry)
    );
    
    // Step 4: Final Carry-Propagate Adder (CPA)
    wire [2*WIDTH-1:0] product_temp;
    final_cpa #(.WIDTH(WIDTH)) final_cpa_inst (
        .sum(sum),
        .carry(carry),
        .product(product_temp)
    );
    
    // Step 5: Control Logic and Valid Signal Generation
    wire valid_out_temp;
    wire done_temp;
    control_logic #(.WIDTH(WIDTH)) control_logic_inst (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .valid_out(valid_out_temp),
        .done(done_temp)
    );
    
    assign product = product_temp;
    assign valid_out = valid_out_temp;
    assign done = done_temp;
endmodule