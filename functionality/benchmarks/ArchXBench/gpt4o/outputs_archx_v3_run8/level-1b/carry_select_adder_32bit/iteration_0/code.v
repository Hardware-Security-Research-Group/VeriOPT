// Helper module for 4-bit Ripple Carry Adder
module ripple_carry_adder_4bit(
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout
);
    wire [3:0] carry;
    
    // Full adder for bit 0
    assign {carry[0], sum[0]} = A[0] + B[0] + cin;
    
    // Full adder for bit 1
    assign {carry[1], sum[1]} = A[1] + B[1] + carry[0];
    
    // Full adder for bit 2
    assign {carry[2], sum[2]} = A[2] + B[2] + carry[1];
    
    // Full adder for bit 3
    assign {cout, sum[3]} = A[3] + B[3] + carry[2];
    
endmodule

// Main module for 32-bit Carry Select Adder
module carry_select_adder_32bit(
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);
    wire [7:0] carry; // Internal carry wires for each block
    
    // Internal wires for partial sums and carry-outs
    wire [3:0] partial_sum0[7:0], partial_sum1[7:0];
    wire carry_out0[7:0], carry_out1[7:0];
    
    // Instantiate 4-bit adder blocks and multiplexers for each 4-bit section
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : adder_blocks
            // Instantiate adder for carry-in 0
            ripple_carry_adder_4bit adder0 (
                .A(A[i*4 +: 4]),
                .B(B[i*4 +: 4]),
                .cin(1'b0),
                .sum(partial_sum0[i]),
                .cout(carry_out0[i])
            );
            
            // Instantiate adder for carry-in 1
            ripple_carry_adder_4bit adder1 (
                .A(A[i*4 +: 4]),
                .B(B[i*4 +: 4]),
                .cin(1'b1),
                .sum(partial_sum1[i]),
                .cout(carry_out1[i])
            );
            
            // Multiplexer to select between adder outputs
            assign sum[i*4 +: 4] = (i == 0 ? cin : carry[i-1]) ? partial_sum1[i] : partial_sum0[i];
            assign carry[i] = (i == 0 ? cin : carry[i-1]) ? carry_out1[i] : carry_out0[i];
        end
    endgenerate
    
    // Final carry-out from the last block
    assign cout = carry[7];

endmodule