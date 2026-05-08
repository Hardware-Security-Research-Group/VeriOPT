// Define a 4-bit adder module to perform the addition
module block_adder_4bit(
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout
);
    // Perform the addition and generate the sum and carry output
    assign sum = A + B + cin;
    assign cout = (A[3] & B[3]) | (A[3] & cin) | (B[3] & cin);
endmodule

// Define the 32-bit Carry Select Adder module
module carry_select_adder_32bit(
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);
    // Step 1: Define the module and parameters
    parameter BLOCK_SIZE = 4;

    // Step 2: Divide the 32-bit adder into 8 blocks
    wire [3:0] block_A [7:0];
    wire [3:0] block_B [7:0];
    wire [3:0] block_sum_0 [7:0];
    wire [3:0] block_sum_1 [7:0];
    wire cout_0 [7:0];
    wire cout_1 [7:0];
    reg [0:7] carry_in; // Declare carry_in as a reg array

    // Step 3: Implement the 4-bit adder module
    // Instantiate 8 instances of the 4-bit adder module
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin
            // Step 4: Connect the blocks and handle carry propagation
            block_adder_4bit block_adder_0(
                .A(block_A[i]),
                .B(block_B[i]),
                .cin(1'b0),
                .sum(block_sum_0[i]),
                .cout(cout_0[i])
            );
            block_adder_4bit block_adder_1(
                .A(block_A[i]),
                .B(block_B[i]),
                .cin(1'b1),
                .sum(block_sum_1[i]),
                .cout(cout_1[i])
            );
        end
    endgenerate

    // Step 5: Assign the inputs to the blocks
    assign block_A[0] = A[3:0];
    assign block_B[0] = B[3:0];
    genvar k;
    generate
        for (k = 1; k < 8; k = k + 1) begin
            assign block_A[k] = A[(k * 4) + 3:(k * 4)];
            assign block_B[k] = B[(k * 4) + 3:(k * 4)];
        end
    endgenerate

    // Step 6: Implement the carry input logic
    // Fix: Use a reg array to store the carry input for each block
    always @(posedge wclk or negedge wrstn) begin
        if (~wrstn) begin
            carry_in[0] <= cin; // Initialize the first carry input
            for (int i = 1; i < 8; i++) begin
                carry_in[i] <= cout_0[i - 1]; // Assign the carry input for each block
            end
        end else begin
            carry_in[0] <= cin;
            for (int i = 1; i < 8; i++) begin
                carry_in[i] <= cout_0[i - 1];
            end
        end
    end

    // Step 7: Select the correct sum and carry output for each block
    wire [3:0] block_sum [7:0];
    wire cout_final;
    genvar j;
    generate
        for (j = 0; j < 8; j = j + 1) begin
            // Fix: Use the carry_in signal to select the correct sum and carry output
            assign block_sum[j] = (carry_in[j] == 1'b0) ? block_sum_0[j] : block_sum_1[j];
        end
    endgenerate

    // Step 8: Assign the outputs
    assign sum = {block_sum[7], block_sum[6], block_sum[5], block_sum[4], block_sum[3], block_sum[2], block_sum[1], block_sum[0]};
    assign cout = cout_1[7]; // Fix: Use the last carry output as the final carry output
endmodule