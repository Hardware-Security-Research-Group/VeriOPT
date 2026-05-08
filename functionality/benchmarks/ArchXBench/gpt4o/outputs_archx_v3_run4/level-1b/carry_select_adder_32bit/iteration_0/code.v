// Helper Module: 4-bit Ripple Carry Adder
module ripple_carry_adder_4bit (
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout
);
    // Internal wires to handle carries between bits
    wire [3:0] carry;

    // Full Adder for each bit
    assign {carry[0], sum[0]} = A[0] + B[0] + cin;
    assign {carry[1], sum[1]} = A[1] + B[1] + carry[0];
    assign {carry[2], sum[2]} = A[2] + B[2] + carry[1];
    assign {cout, sum[3]} = A[3] + B[3] + carry[2];
endmodule

// Main Module: 32-bit Carry Select Adder
module carry_select_adder_32bit (
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);

    // Step 1: Divide the 32-bit Addition into 4-bit Blocks
    wire [7:0] carry; // Internal carry between blocks

    // Step 2: Compute Sums and Carry-Outs for Both Carry-In Scenarios
    wire [3:0] sum_c0 [7:0]; // Sum when carry-in is 0
    wire [3:0] sum_c1 [7:0]; // Sum when carry-in is 1
    wire carry_out_c0 [7:0]; // Carry-out when carry-in is 0
    wire carry_out_c1 [7:0]; // Carry-out when carry-in is 1

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin: block
            // Substep 2a: Instantiate two 4-bit ripple carry adders for each block
            ripple_carry_adder_4bit adder_c0 (
                .A(A[i*4 +: 4]),
                .B(B[i*4 +: 4]),
                .cin(1'b0),
                .sum(sum_c0[i]),
                .cout(carry_out_c0[i])
            );

            ripple_carry_adder_4bit adder_c1 (
                .A(A[i*4 +: 4]),
                .B(B[i*4 +: 4]),
                .cin(1'b1),
                .sum(sum_c1[i]),
                .cout(carry_out_c1[i])
            );

            // Step 3: Use Multiplexers to Select the Correct Sum and Carry-Out
            // Substep 3a: Use a multiplexer to select the correct sum
            assign sum[i*4 +: 4] = (i == 0) ? (cin ? sum_c1[i] : sum_c0[i]) :
                                    (carry[i-1] ? sum_c1[i] : sum_c0[i]);

            // Substep 3b: Use a multiplexer to select the correct carry-out
            assign carry[i] = (i == 0) ? (cin ? carry_out_c1[i] : carry_out_c0[i]) :
                              (carry[i-1] ? carry_out_c1[i] : carry_out_c0[i]);
        end
    endgenerate

    // Step 4: Manage Carry Propagation
    // Substep 4c: The final carry-out from the last block
    assign cout = carry[7];
endmodule