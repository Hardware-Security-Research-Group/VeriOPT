// ALU module for a 32-bit MIPS-ISA CPU
module alu(
    input [31:0] a,          // 32-bit input operand a
    input [31:0] b,          // 32-bit input operand b
    input [5:0] aluc,        // 6-bit control signal for operation selection
    output reg [31:0] r,     // 32-bit output result
    output reg zero,         // 1-bit output indicating if the result is zero
    output reg carry,        // 1-bit output indicating if there is a carry bit
    output reg negative,     // 1-bit output indicating if the result is negative
    output reg overflow,     // 1-bit output indicating if there is an overflow
    output reg flag          // 1-bit output flag for SLT and SLTU
);

    // Step 1: Define Parameters for ALU Operations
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

    // Step 2: Declare Internal Variables
    reg [63:0] res;                  // 64-bit register for storing operation result
    wire signed [31:0] signed_a = a; // Signed version of operand a
    wire signed [31:0] signed_b = b; // Signed version of operand b

    // Step 3: Assign Initial Values and Conditions
    always @(*) begin
        // Assign result to the lower 32 bits of res
        r = res[31:0];

        // Determine flag for SLT and SLTU operations
        flag = (aluc == SLT && signed_a < signed_b) || (aluc == SLTU && a < b);

        // Set zero output
        zero = (r == 32'b0);

        // Assign negative flag based on sign bit of the result
        negative = r[31];

        // Default carry and overflow to 0
        carry = 0;
        overflow = 0;

        // Step 4: Define the ALU Operations
        case (aluc)
            ADD: begin
                {carry, res} = {1'b0, a} + {1'b0, b}; // Perform addition
                // Fix: Correctly calculate carry and overflow for ADD operation
                overflow = (signed_a[31] == signed_b[31]) && (r[31] != signed_a[31]); // Determine overflow
            end
            ADDU: begin
                {carry, res} = {1'b0, a} + {1'b0, b}; // Perform unsigned addition
                // Fix: Ensure carry is correctly calculated for ADDU
            end
            SUB: begin
                {carry, res} = {1'b0, a} - {1'b0, b}; // Perform subtraction
                // Fix: Correctly calculate carry and overflow for SUB operation
                overflow = (signed_a[31] != signed_b[31]) && (r[31] != signed_a[31]); // Determine overflow
            end
            SUBU: begin
                {carry, res} = {1'b0, a} - {1'b0, b}; // Perform unsigned subtraction
                // Fix: Ensure carry is correctly calculated for SUBU
            end
            AND: begin
                res = a & b; // Perform bitwise AND
            end
            OR: begin
                res = a | b; // Perform bitwise OR
            end
            XOR: begin
                res = a ^ b; // Perform bitwise XOR
            end
            NOR: begin
                res = ~(a | b); // Perform bitwise NOR
            end
            SLT: begin
                res = signed_a < signed_b; // Set less than
            end
            SLTU: begin
                res = a < b; // Set unsigned less than
            end
            SLL: begin
                res = b << a[4:0]; // Logical shift left
            end
            SRL: begin
                res = b >> a[4:0]; // Logical shift right
            end
            SRA: begin
                res = $signed(b) >>> a[4:0]; // Arithmetic shift right
            end
            SLLV: begin
                res = b << a[4:0]; // Variable logical shift left
            end
            SRLV: begin
                res = b >> a[4:0]; // Variable logical shift right
            end
            SRAV: begin
                res = $signed(b) >>> a[4:0]; // Variable arithmetic shift right
            end
            LUI: begin
                res = {b[15:0], 16'b0}; // Load upper immediate
            end
            default: begin
                res = 64'bz; // Default to high-impedance
            end
        endcase
    end
endmodule