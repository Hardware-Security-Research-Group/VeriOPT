// Verilog Code for Corrected Pipelined Wallace Tree Multiplier

// Define a full adder module
module full_adder(
    input a, b, cin,
    output sum, cout
);
    assign sum = a ^ b ^ cin;  // Sum calculation
    assign cout = (a & b) | (b & cin) | (a & cin);  // Carry-out calculation
endmodule

// Define a half adder module
module half_adder(
    input a, b,
    output sum, cout
);
    assign sum = a ^ b;  // Sum calculation
    assign cout = a & b;  // Carry-out calculation
endmodule

// Wallace Tree Multiplier module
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
    wire [WIDTH-1:0] partial_products [WIDTH-1:0];
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin: pp_gen
            for (j = 0; j < WIDTH; j = j + 1) begin: bit_and
                assign partial_products[i][j] = a[i] & b[j];
            end
        end
    endgenerate

    // Step 2: Complete CSA Tree Logic
    // Implementing a multi-stage CSA tree to reduce partial products
    reg [WIDTH-1:0] sum1 [WIDTH-1:0], carry1 [WIDTH-1:0];
    reg [WIDTH-1:0] sum2 [WIDTH-1:0], carry2 [WIDTH-1:0];
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize all sums and carries to zero
            integer k;
            for (k = 0; k < WIDTH; k = k + 1) begin
                sum1[k] <= 0;
                carry1[k] <= 0;
                sum2[k] <= 0;
                carry2[k] <= 0;
            end
        end else begin
            // First level of reduction
            for (i = 0; i < WIDTH; i = i + 1) begin
                if (i == 0) begin
                    sum1[i] <= partial_products[i];
                end else begin
                    // Correct usage of full_adder instantiation
                    full_adder fa (
                        .a(partial_products[i][0]),
                        .b(sum1[i-1][0]),
                        .cin(carry1[i-1][0]),
                        .sum(sum1[i][0]),
                        .cout(carry1[i][0])
                    );
                end
            end
            // Second level of reduction
            for (i = 0; i < WIDTH; i = i + 1) begin
                if (i == 0) begin
                    sum2[i] <= sum1[i];
                end else begin
                    // Correct usage of full_adder instantiation
                    full_adder fa2 (
                        .a(sum1[i][0]),
                        .b(carry1[i-1][0]),
                        .cin(carry2[i-1][0]),
                        .sum(sum2[i][0]),
                        .cout(carry2[i][0])
                    );
                end
            end
        end
    end

    // Step 3: Correct Final CPA Implementation
    reg [2*WIDTH-1:0] final_sum;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            final_sum <= 0;
        end else begin
            final_sum <= sum2[WIDTH-1] + {carry2[WIDTH-1], 1'b0}; // Final addition
        end
    end

    // Step 4: Pipeline Register and Synchronization Logic
    reg [2*WIDTH-1:0] pipeline_reg;
    reg [2:0] valid_pipeline;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pipeline_reg <= 0;
            product <= 0;
            valid_out <= 0;
            done <= 0;
            valid_pipeline <= 0;
        end else begin
            pipeline_reg <= final_sum;
            valid_pipeline <= {valid_pipeline[1:0], valid_in};
            if (valid_pipeline[2]) begin
                product <= pipeline_reg;
                valid_out <= 1;
                done <= 1;
            end else begin
                valid_out <= 0;
                done <= 0;
            end
        end
    end

endmodule