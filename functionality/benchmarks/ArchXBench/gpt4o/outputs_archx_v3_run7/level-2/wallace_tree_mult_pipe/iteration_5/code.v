`timescale 1ns/1ps

// Full Adder Module
module full_adder(
    input wire a, 
    input wire b, 
    input wire cin,
    output wire sum, 
    output wire cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (cin & a);
endmodule

// Half Adder Module
module half_adder(
    input wire a, 
    input wire b,
    output wire sum, 
    output wire cout
);
    assign sum = a ^ b;
    assign cout = a & b;
endmodule

// Wallace Tree Multiplier with Pipelining
module wallace_tree_mult #(
    parameter WIDTH = 16,
    parameter PIPELINED = 1
) (
    input wire clk,
    input wire rst,
    input wire [WIDTH-1:0] a,
    input wire [WIDTH-1:0] b,
    input wire valid_in,
    output reg [2*WIDTH-1:0] product,
    output reg valid_out,
    output reg done
);

    // Partial Product Generation
    reg [WIDTH-1:0] partial_products [WIDTH-1:0];
    integer i, j;
    always @(*) begin
        for (i = 0; i < WIDTH; i = i + 1) begin
            for (j = 0; j < WIDTH; j = j + 1) begin
                partial_products[i][j] = a[i] & b[j];
            end
        end
    end

    // Carry-Save Adder (CSA) Tree Construction
    reg [WIDTH:0] sum [WIDTH-1:0];
    reg [WIDTH:0] carry [WIDTH-1:0];
    always @(*) begin
        for (i = 0; i < WIDTH-1; i = i + 1) begin
            for (j = 0; j < WIDTH; j = j + 1) begin
                if (i == 0) begin
                    // Fix: Ensure full adder instantiation is correct
                    full_adder fa(
                        .a(partial_products[i][j]),
                        .b(partial_products[i+1][j]),
                        .cin(0),
                        .sum(sum[i][j]),
                        .cout(carry[i][j])
                    );
                end else begin
                    // Fix: Correctly use previous sums and carries
                    full_adder fa(
                        .a(sum[i-1][j]),
                        .b(partial_products[i+1][j]),
                        .cin(carry[i-1][j]),
                        .sum(sum[i][j]),
                        .cout(carry[i][j])
                    );
                end
            end
        end
    end

    // Pipelining the CSA Tree
    generate
        if (PIPELINED) begin: pipeline
            reg [WIDTH-1:0] pipeline_stage [WIDTH-1:0];
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    for (i = 0; i < WIDTH; i = i + 1) begin
                        pipeline_stage[i] <= 0;
                    end
                end else begin
                    for (i = 0; i < WIDTH; i = i + 1) begin
                        pipeline_stage[i] <= sum[i]; // Update with actual logic
                    end
                end
            end
        end
    endgenerate

    // Final Carry-Propagate Adder (CPA)
    reg [WIDTH-1:0] final_sum;
    reg [WIDTH:0] final_carry;
    always @(*) begin
        // Fix: Ensure CPA logic is correctly implemented
        {final_carry[WIDTH-1], final_sum} = sum[WIDTH-2] + carry[WIDTH-2];
    end

    // Updating product and control signals
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
            valid_out <= 0;
            done <= 0;
        end else if (valid_in) begin
            // Compute final product
            product <= {final_carry[WIDTH-1], final_sum}; // Ensure product is correctly assigned
            valid_out <= 1;
            done <= 1;
        end else begin
            valid_out <= 0;
            done <= 0;
        end
    end

endmodule