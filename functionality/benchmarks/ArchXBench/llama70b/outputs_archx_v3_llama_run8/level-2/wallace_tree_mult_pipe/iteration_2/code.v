// Module: carry_save_adder (CSA)
module carry_save_adder #(parameter WIDTH = 16) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [WIDTH-1:0] c,
    output [WIDTH-1:0] sum,
    output [WIDTH-1:0] carry
);
    // Step 2: Carry-Save Adder (CSA) Construction
    // Implement CSA using full and half adders
    assign sum = a ^ b ^ c;
    assign carry = (a & b) | (a & c) | (b & c);
endmodule

// Module: final_carry_propagate_adder (CPA)
module final_carry_propagate_adder #(parameter WIDTH = 16) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output [WIDTH-1:0] sum
);
    // Step 4: Final Carry-Propagate Adder (CPA)
    // Implement CPA using ripple-carry adder
    assign sum = a + b;
endmodule

// Module: wallace_tree_mult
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

    // Step 1: Partial Product Generation
    wire [WIDTH-1:0] partial_products [WIDTH-1:0];
    genvar i;
    generate
        for (i = 0; i < WIDTH; i++) begin
            assign partial_products[i] = a & (b >> i);
        end
    endgenerate

    // Step 2: Carry-Save Adder (CSA) Tree Construction
    // Determine the number of CSA levels required based on the operand width WIDTH
    localparam CSA_LEVELS = $clog2(WIDTH);
    wire [WIDTH-1:0] csa_outputs [CSA_LEVELS-1:0][WIDTH-1:0];
    wire [WIDTH-1:0] csa_carries [CSA_LEVELS-1:0][WIDTH-1:0];

    // Step 3: Pipelined CSA Tree
    // Insert pipeline registers between CSA levels to improve throughput
    reg [WIDTH-1:0] csa_outputs_pipe [CSA_LEVELS-1:0][WIDTH-1:0];
    reg [WIDTH-1:0] csa_carries_pipe [CSA_LEVELS-1:0][WIDTH-1:0];
    genvar j;
    generate
        for (j = 0; j < CSA_LEVELS-1; j++) begin
            carry_save_adder csa_inst (
                .a(partial_products[j*2]),
                .b(partial_products[j*2+1]),
                .c(csa_carries[j][0]),
                .sum(csa_outputs[j][0]),
                .carry(csa_carries[j+1][0])
            );
            // Fix: Register the outputs of each CSA level
            always @(posedge clk or negedge rst) begin
                if (~rst) begin
                    csa_outputs_pipe[j][0] <= 'd0;
                    csa_carries_pipe[j][0] <= 'd0;
                end else begin
                    csa_outputs_pipe[j][0] <= csa_outputs[j][0];
                    csa_carries_pipe[j][0] <= csa_carries[j][0];
                end
            end
        end
    endgenerate

    // Step 4: Final Carry-Propagate Adder (CPA)
    wire [WIDTH-1:0] cpa_sum;
    wire [WIDTH-1:0] cpa_carry;
    final_carry_propagate_adder cpa_inst (
        .a(csa_outputs_pipe[CSA_LEVELS-1][0]),
        .b(csa_carries_pipe[CSA_LEVELS-1][0]),
        .sum(cpa_sum)
    );
    // Fix: Connect cpa_carry to the output of the CPA instance
    assign cpa_carry = cpa_sum[WIDTH-1];

    // Step 5: Output Generation
    assign product = {cpa_carry, cpa_sum};
    // Fix: Generate valid_out based on the output of the multiplier
    reg valid_out_reg;
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            valid_out_reg <= 1'b0;
        end else if (valid_in) begin
            valid_out_reg <= 1'b1;
        end else if (done) begin
            valid_out_reg <= 1'b0;
        end
    end
    assign valid_out = valid_out_reg;

    // Fix: Generate done signal based on the output of the multiplier
    reg done_reg;
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            done_reg <= 1'b0;
        end else if (valid_in) begin
            done_reg <= 1'b0;
        end else if (valid_out) begin
            done_reg <= 1'b1;
        end
    end
    assign done = done_reg;

endmodule