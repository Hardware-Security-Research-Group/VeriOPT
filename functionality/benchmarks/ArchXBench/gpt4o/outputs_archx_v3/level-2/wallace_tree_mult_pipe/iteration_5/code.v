// Helper module for full adder
module full_adder (
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    // Correctly assign sum and carry out
    assign {cout, sum} = a + b + cin;
endmodule

// Helper module for half adder
module half_adder (
    input a,
    input b,
    output sum,
    output cout
);
    // Correct XOR for sum and AND for carry out
    assign sum = a ^ b;
    assign cout = a & b;
endmodule

// Main module for the pipelined Wallace Tree Multiplier
module wallace_tree_mult #(
    parameter WIDTH = 16,  // Parameter for bit width
    parameter PIPELINED = 1 // Parameter to enable pipelining
) (
    input clk,  // Clock input
    input rst,  // Reset input
    input [WIDTH-1:0] a,  // Operand A
    input [WIDTH-1:0] b,  // Operand B
    input valid_in,  // Input valid signal
    output reg [2*WIDTH-1:0] product,  // Output product
    output reg valid_out,  // Output valid signal
    output reg done  // Signal indicating operation is done
);

    // Step 2: Partial Product Generation
    wire [WIDTH-1:0] partial_products [WIDTH-1:0];
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : pp_gen
            for (j = 0; j < WIDTH; j = j + 1) begin : pp_col
                // Generate partial products
                assign partial_products[i][j] = a[j] & b[i];
            end
        end
    endgenerate

    // Step 3: CSA Tree Construction
    reg [WIDTH:0] sum_stage [WIDTH-1:0];
    reg [WIDTH:0] carry_stage [WIDTH-1:0];

    // Implement CSA logic using full adders
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            integer k;
            for (k = 0; k < WIDTH; k = k + 1) begin
                // Initialize sum and carry stages
                sum_stage[k] <= 0;
                carry_stage[k] <= 0;
            end
        end else begin
            integer m, n;
            for (m = 0; m < WIDTH-1; m = m + 1) begin
                for (n = 0; n < WIDTH-1; n = n + 1) begin
                    wire sum, carry;
                    // Instantiate full adder for CSA logic
                    full_adder fa (
                        .a(partial_products[m][n]),
                        .b(sum_stage[m][n]),
                        .cin(carry_stage[m][n]),
                        .sum(sum),
                        .cout(carry)
                    );
                    // Update sum and carry stages
                    sum_stage[m][n] <= sum;
                    carry_stage[m][n+1] <= carry;
                end
            end
        end
    end

    // Step 5: Final Carry-Propagate Adder (CPA)
    wire [2*WIDTH-1:0] final_sum;
    assign final_sum = {carry_stage[WIDTH-1], sum_stage[WIDTH-1]};  // Compute final sum

    // Step 6: Control Logic
    reg [WIDTH-1:0] pipeline_counter;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pipeline_counter <= 0;
            valid_out <= 0;
            done <= 0;
        end else if (valid_in) begin
            pipeline_counter <= pipeline_counter + 1;
            if (pipeline_counter == WIDTH) begin
                valid_out <= 1;
                done <= 1;
            end else begin
                valid_out <= 0;
                done <= 0;
            end
        end
    end

    // Step 8: Output Assignment
    always @(posedge clk) begin
        if (valid_out) begin
            product <= final_sum;  // Assign final sum to product
        end
    end

endmodule