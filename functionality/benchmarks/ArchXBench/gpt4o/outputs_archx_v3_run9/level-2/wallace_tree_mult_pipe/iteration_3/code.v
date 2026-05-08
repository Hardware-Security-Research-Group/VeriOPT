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

    // Step 2: Enhanced CSA Tree Construction with Initialization
    wire [WIDTH-1:0] sum[2:0], carry[2:0];
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin: csa_stage
            if (i == 0) begin
                assign sum[0][i] = partial_products[i][0];
                assign carry[0][i] = 0;
            end else begin
                full_adder fa (
                    .a(partial_products[i][0]),
                    .b(sum[0][i-1]),
                    .cin(carry[0][i-1]),
                    .sum(sum[0][i]),
                    .cout(carry[0][i])
                );
            end
        end
    endgenerate

    // Step 3: Pipeline Register Insertion with Initialization
    reg [WIDTH-1:0] pipeline_sum [2:0];
    reg [WIDTH-1:0] pipeline_carry [2:0];
    generate
        if (PIPELINED) begin: pipeline_regs
            for (i = 0; i < WIDTH; i = i + 1) begin: pipeline_init
                always @(posedge clk or posedge rst) begin
                    if (rst) begin
                        pipeline_sum[0][i] <= 0;
                        pipeline_carry[0][i] <= 0;
                    end else begin
                        pipeline_sum[0][i] <= sum[0][i];
                        pipeline_carry[0][i] <= carry[0][i];
                    end
                end
            end
        end
    endgenerate

    // Step 4: Corrected Final CPA with Initialization
    reg [2*WIDTH-1:0] final_sum;
    reg [2*WIDTH-1:0] cpa_input1, cpa_input2;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            final_sum <= 0;
            cpa_input1 <= 0;
            cpa_input2 <= 0;
        end else begin
            cpa_input1 <= {carry[0], sum[0]};
            cpa_input2 <= {carry[1], sum[1]};
            final_sum <= cpa_input1 + cpa_input2;
        end
    end

    // Step 5: Control Logic for Valid Signals with Initialization
    reg [2:0] valid_pipeline;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
            valid_out <= 0;
            done <= 0;
            valid_pipeline <= 0;
        end else begin
            valid_pipeline <= {valid_pipeline[1:0], valid_in};
            if (valid_pipeline[2]) begin
                product <= final_sum;
                valid_out <= 1;
                done <= 1;
            end else begin
                valid_out <= 0;
                done <= 0;
            end
        end
    end

endmodule