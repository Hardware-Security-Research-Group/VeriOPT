// Define the 4-bit Carry Lookahead Adder (CLA) module
module cla_4bit(
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout
);
    // Implement the 4-bit CLA block
    wire [3:0] p; // generate signal
    wire [3:0] g; // propagate signal
    assign p = A | B; // p = A OR B
    assign g = A & B; // g = A AND B
    assign sum = A ^ B ^ cin; // sum = A XOR B XOR cin
    assign cout = (g[0] & (p[1] | p[2] | p[3])) | (g[1] & (p[2] | p[3])) | (g[2] & p[3]) | (cin & (p[0] | p[1] | p[2] | p[3]));
endmodule

// Define the 32-bit Ripple Carry Adder module
module rca_32bit_4bit_cla(
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);
    // Implement the 32-bit Ripple Carry Adder
    wire [3:0] carry0, carry1, carry2, carry3, carry4, carry5, carry6, carry7;
    wire [31:0] sum_wire;
    reg [3:0] carry_reg0, carry_reg1, carry_reg2, carry_reg3, carry_reg4, carry_reg5, carry_reg6, carry_reg7;
    
    // Instantiate the first 4-bit CLA block
    cla_4bit cla0(
       .A(A[3:0]),
       .B(B[3:0]),
       .cin(cin),
       .sum(sum_wire[3:0]),
       .cout(carry0)
    );
    
    // Register the carry-out signal of the first 4-bit CLA block
    // FIX: Use a register to store the carry-out signal
    always @(posedge A or posedge B or posedge cin) begin
        carry_reg0 <= carry0;
    end
    
    // Instantiate the second 4-bit CLA block
    cla_4bit cla1(
       .A(A[7:4]),
       .B(B[7:4]),
       .cin(carry_reg0), // FIX: Use the registered carry-out signal as the carry-in signal
       .sum(sum_wire[7:4]),
       .cout(carry1)
    );
    
    // Register the carry-out signal of the second 4-bit CLA block
    // FIX: Use a register to store the carry-out signal
    always @(posedge A or posedge B or posedge carry_reg0) begin
        carry_reg1 <= carry1;
    end
    
    // Instantiate the remaining 4-bit CLA blocks
    cla_4bit cla2(
       .A(A[11:8]),
       .B(B[11:8]),
       .cin(carry_reg1), // FIX: Use the registered carry-out signal as the carry-in signal
       .sum(sum_wire[11:8]),
       .cout(carry2)
    );
    
    always @(posedge A or posedge B or posedge carry_reg1) begin
        carry_reg2 <= carry2;
    end
    
    cla_4bit cla3(
       .A(A[15:12]),
       .B(B[15:12]),
       .cin(carry_reg2), // FIX: Use the registered carry-out signal as the carry-in signal
       .sum(sum_wire[15:12]),
       .cout(carry3)
    );
    
    always @(posedge A or posedge B or posedge carry_reg2) begin
        carry_reg3 <= carry3;
    end
    
    cla_4bit cla4(
       .A(A[19:16]),
       .B(B[19:16]),
       .cin(carry_reg3), // FIX: Use the registered carry-out signal as the carry-in signal
       .sum(sum_wire[19:16]),
       .cout(carry4)
    );
    
    always @(posedge A or posedge B or posedge carry_reg3) begin
        carry_reg4 <= carry4;
    end
    
    cla_4bit cla5(
       .A(A[23:20]),
       .B(B[23:20]),
       .cin(carry_reg4), // FIX: Use the registered carry-out signal as the carry-in signal
       .sum(sum_wire[23:20]),
       .cout(carry5)
    );
    
    always @(posedge A or posedge B or posedge carry_reg4) begin
        carry_reg5 <= carry5;
    end
    
    cla_4bit cla6(
       .A(A[27:24]),
       .B(B[27:24]),
       .cin(carry_reg5), // FIX: Use the registered carry-out signal as the carry-in signal
       .sum(sum_wire[27:24]),
       .cout(carry6)
    );
    
    always @(posedge A or posedge B or posedge carry_reg5) begin
        carry_reg6 <= carry6;
    end
    
    cla_4bit cla7(
       .A(A[31:28]),
       .B(B[31:28]),
       .cin(carry_reg6), // FIX: Use the registered carry-out signal as the carry-in signal
       .sum(sum_wire[31:28]),
       .cout(cout)
    );
    
    // Assign the sum wire to the output sum
    assign sum = sum_wire;
    
endmodule