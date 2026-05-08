`timescale 1ns/1ps

// Define a Full Adder module
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign {cout, sum} = a + b + cin;  // Correctly handle sum and carry outputs
endmodule

// Define a Half Adder module
module half_adder(
    input a,
    input b,
    output sum,
    output cout
);
    assign {cout, sum} = a + b;  // Correctly handle sum and carry outputs
endmodule

// Define the main module for the pipelined Wallace Tree Multiplier
module wallace_tree_mult #(
    parameter WIDTH = 16,
    parameter PIPELINED = 1
) (
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input valid_in,
    output reg [2*WIDTH-1:0] product,
    output reg valid_out,
    output reg done
);

    // Step 1: Partial Product Generation
    reg [WIDTH-1:0] partial_products[WIDTH-1:0];
    integer i, j;
    always @(*) begin
        for (i = 0; i < WIDTH; i = i + 1) begin
            for (j = 0; j < WIDTH; j = j + 1) begin
                partial_products[i][j] = a[i] & b[j];
            end
        end
    end

    // Step 2: CSA Tree Construction
    reg [WIDTH-1:0] csa_sum[WIDTH-1:0];
    reg [WIDTH-1:0] csa_carry[WIDTH-1:0];
    always @(*) begin
        // Initialize sums and carries to zero
        for (i = 0; i < WIDTH; i = i + 1) begin
            csa_sum[i] = 0;
            csa_carry[i] = 0;
        end
        // Reduce partial products using CSAs
        // Note: This is a simplified representation. A real implementation would require multiple levels of adders.
        for (i = 0; i < WIDTH - 1; i = i + 1) begin
            for (j = 0; j < WIDTH - 1; j = j + 1) begin
                if (j == 0) begin
                    half_adder ha(
                        .a(partial_products[i][j]),
                        .b(partial_products[i+1][j]),
                        .sum(csa_sum[i][j]),
                        .cout(csa_carry[i][j])
                    );
                end else begin
                    full_adder fa(
                        .a(partial_products[i][j]),
                        .b(partial_products[i+1][j]),
                        .cin(csa_carry[i-1][j-1]),
                        .sum(csa_sum[i][j]),
                        .cout(csa_carry[i][j])
                    );
                end
            end
        end
    end

    // Step 3: Pipelining Between CSA Levels
    reg [WIDTH-1:0] pipeline_sum[WIDTH-1:0];
    reg [WIDTH-1:0] pipeline_carry[WIDTH-1:0];
    reg pipeline_valid;  // Fixed: Changed from [WIDTH-1:0] to a single register
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < WIDTH; i = i + 1) begin
                pipeline_sum[i] <= 0;
                pipeline_carry[i] <= 0;
            end
            pipeline_valid <= 0;  // Fixed: Correctly reset the valid flag
        end else if (PIPELINED) begin
            for (i = 0; i < WIDTH; i = i + 1) begin
                pipeline_sum[i] <= csa_sum[i];
                pipeline_carry[i] <= csa_carry[i];
            end
            pipeline_valid <= valid_in;
        end
    end

    // Step 4: Final Carry-Propagate Adder (CPA)
    reg [2*WIDTH-1:0] final_sum;
    reg [2*WIDTH-1:0] final_carry;
    always @(*) begin
        // Fixed: Ensure correct bit-width handling, and initialization
        final_sum = 0;
        final_carry = 0;
        // Simplified CPA logic for demonstration
        {final_carry[WIDTH-1:0], final_sum[WIDTH-1:0]} = pipeline_sum[WIDTH-1] + pipeline_carry[WIDTH-1];
    end

    // Step 5: Output and Control Signal Handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
            valid_out <= 0;
            done <= 0;
        end else begin
            product <= final_sum + final_carry;  // Compute the final product
            valid_out <= pipeline_valid;  // Correctly propagate valid signal
            done <= pipeline_valid;  // Set done based on valid
        end
    end

endmodule