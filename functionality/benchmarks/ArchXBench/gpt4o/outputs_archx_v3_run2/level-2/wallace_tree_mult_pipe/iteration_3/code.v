// Helper module: Full Adder
module full_adder (
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign {cout, sum} = a + b + cin;
endmodule

// Helper module: Half Adder
module half_adder (
    input a,
    input b,
    output sum,
    output cout
);
    assign {cout, sum} = a + b;
endmodule

// Wallace Tree Multiplier Module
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
    reg [WIDTH-1:0] partial_products [0:WIDTH-1];
    integer i, j;
    always @* begin
        for (i = 0; i < WIDTH; i = i + 1) begin
            for (j = 0; j < WIDTH; j = j + 1) begin
                partial_products[i][j] = a[i] & b[j];
            end
        end
    end

    // Step 2: Carry-Save Adder (CSA) Tree Construction
    reg [WIDTH-1:0] CSA_tree [0:WIDTH-1][0:WIDTH-1];
    reg [WIDTH-1:0] final_carry;  // Changed from wire to reg to store intermediate carry values
    reg [WIDTH-1:0] final_sum;    // Declare final_sum as reg to store intermediate results

    // Revised CSA Tree Construction using full adders
    always @* begin
        // Initial layer (partial products)
        for (i = 0; i < WIDTH; i = i + 1) begin
            CSA_tree[0][i] = partial_products[i];
        end

        // Example CSA stages using full adders
        for (i = 1; i < WIDTH-1; i = i + 1) begin  // Correct loop bounds
            for (j = 0; j < WIDTH-i-1; j = j + 1) begin  // Adjust loop bounds and ensure connections
                full_adder fa(
                    .a(CSA_tree[i-1][j]),
                    .b(CSA_tree[i-1][j+1]),
                    .cin(CSA_tree[i-1][j+2]),
                    .sum(CSA_tree[i][j]),
                    .cout(final_carry[j])
                );
            end
        end

        // Assign the final_sum from the last stage of CSA_tree
        final_sum = CSA_tree[WIDTH-2][0];  // Example assignment, adjust as needed
    end

    // Step 3: Pipelining the CSA Tree
    reg [WIDTH-1:0] pipeline_registers [0:WIDTH-1];
    reg valid_pipeline [0:WIDTH-1];
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < WIDTH; i = i + 1) begin
                pipeline_registers[i] <= 0;
                valid_pipeline[i] <= 0;
            end
        end else if (PIPELINED) begin
            for (i = 0; i < WIDTH-1; i = i + 1) begin
                pipeline_registers[i+1] <= CSA_tree[i][0];
                valid_pipeline[i+1] <= valid_pipeline[i];
            end
            pipeline_registers[0] <= CSA_tree[WIDTH-1][0];
            valid_pipeline[0] <= valid_in;
        end
    end

    // Step 4: Final Carry-Propagate Adder (CPA)
    reg [2*WIDTH-1:0] final_product;
    wire [2*WIDTH-1:0] sum_result;
    assign sum_result = {final_sum, 1'b0} + {final_carry, 1'b0};  // Corrected to ensure proper width

    // Step 5: Output Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
            valid_out <= 0;
            done <= 0;
        end else begin
            product <= sum_result;
            valid_out <= valid_pipeline[WIDTH-1];
            done <= valid_pipeline[WIDTH-1];
        end
    end

    // Step 6: Reset Logic
    // Already handled in the clocked processes above

    // Step 7: Optional Features
    // Handled with PIPELINED parameter

endmodule