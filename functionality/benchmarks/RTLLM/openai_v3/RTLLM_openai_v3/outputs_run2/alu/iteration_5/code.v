`timescale 1ns / 1ps

// ALU module for a 32-bit MIPS-ISA CPU
module alu(
    input [31:0] a,        // 32-bit input operand
    input [31:0] b,        // 32-bit input operand
    input [5:0] aluc,      // 6-bit control signal for selecting the operation
    output reg [31:0] r,   // 32-bit output for the result
    output zero,           // 1-bit output indicating if the result is zero
    output reg carry,      // 1-bit output indicating if there is a carry bit
    output negative,       // 1-bit output indicating if the result is negative
    output reg overflow,   // 1-bit output indicating if there is an overflow
    output reg flag        // 1-bit output for SLT and SLTU operations
);

    // Parameter Definition: Define operation codes
    parameter ADD   = 6'b100000;
    parameter ADDU  = 6'b100001;
    parameter SUB   = 6'b100010;
    parameter SUBU  = 6'b100011;
    parameter AND   = 6'b100100;
    parameter OR    = 6'b100101;
    parameter XOR   = 6'b100110;
    parameter NOR   = 6'b100111;
    parameter SLT   = 6'b101010;
    parameter SLTU  = 6'b101011;
    parameter SLL   = 6'b000000;
    parameter SRL   = 6'b000010;
    parameter SRA   = 6'b000011;
    parameter SLLV  = 6'b000100;
    parameter SRLV  = 6'b000110;
    parameter SRAV  = 6'b000111;
    parameter LUI   = 6'b001111;

    // Internal Signals: Signed versions of inputs for arithmetic operations
    wire signed [31:0] signed_a = a;
    wire signed [31:0] signed_b = b;

    // Internal register for storing the result
    reg [31:0] res;

    // Assign the result to the output
    assign r = res;

    // Zero flag: Set if the result is zero
    assign zero = (res == 32'b0);
    
    // Negative flag: Set if the most significant bit of the result is 1
    assign negative = res[31];

    // Always block for the main logic of ALU
    always @(*) begin
        // Default assignments for flags
        carry = 0;
        overflow = 0;
        flag = 0;
        res = 32'bz;  // Default to high-impedance

        case (aluc)
            // ADD operation
            ADD: begin
                {carry, res} = signed_a + signed_b;
                overflow = (signed_a[31] == signed_b[31]) && (res[31] != signed_a[31]);
            end

            // ADDU operation (unsigned addition)
            ADDU: begin
                {carry, res} = a + b;
            end

            // SUB operation
            SUB: begin
                {carry, res} = signed_a - signed_b;
                overflow = (signed_a[31] != signed_b[31]) && (res[31] != signed_a[31]);
            end

            // SUBU operation (unsigned subtraction)
            SUBU: begin
                {carry, res} = a - b;
            end

            // AND operation
            AND: begin
                res = a & b;
            end

            // OR operation
            OR: begin
                res = a | b;
            end

            // XOR operation
            XOR: begin
                res = a ^ b;
            end

            // NOR operation
            NOR: begin
                res = ~(a | b);
            end

            // SLT operation (set less than, signed)
            SLT: begin
                res = signed_a < signed_b ? 1 : 0;
                flag = res[0];
            end

            // SLTU operation (set less than, unsigned)
            SLTU: begin
                res = a < b ? 1 : 0;
                flag = res[0];
            end

            // SLL operation (logical left shift)
            SLL: begin
                res = b << a[4:0];
            end

            // SRL operation (logical right shift)
            SRL: begin
                res = b >> a[4:0];
            end

            // SRA operation (arithmetic right shift)
            SRA: begin
                res = $signed(b) >>> a[4:0];
            end

            // SLLV operation (variable logical left shift)
            SLLV: begin
                res = b << a[4:0];
            end

            // SRLV operation (variable logical right shift)
            SRLV: begin
                res = b >> a[4:0];
            end

            // SRAV operation (variable arithmetic right shift)
            SRAV: begin
                res = $signed(b) >>> a[4:0];
            end

            // LUI operation (load upper immediate)
            LUI: begin
                res = {b[15:0], 16'b0};
            end

            // Default case
            default: begin
                res = 32'bz; // High-impedance for undefined operations
            end
        endcase
    end

endmodule