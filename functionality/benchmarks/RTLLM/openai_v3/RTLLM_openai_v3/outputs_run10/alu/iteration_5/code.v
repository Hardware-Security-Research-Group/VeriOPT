module alu (
    input [31:0] a,       // 32-bit input operand a
    input [31:0] b,       // 32-bit input operand b
    input [5:0] aluc,     // 6-bit control signal for selecting operation
    output [31:0] r,      // 32-bit output result
    output zero,          // 1-bit output indicating if the result is zero
    output carry,         // 1-bit output indicating if there is a carry
    output negative,      // 1-bit output indicating if the result is negative
    output overflow,      // 1-bit output indicating if there is an overflow
    output flag           // 1-bit output for SLT and SLTU flag
);

    // Step 1: Parameters Declaration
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

    // Step 2: Registers and Wires Declaration
    reg [32:0] res;  // 33-bit register to include carry bit
    wire signed [31:0] a_signed = a;  // Signed wire for operand a
    wire signed [31:0] b_signed = b;  // Signed wire for operand b

    // Step 3: Result Assignment and Flag Calculation
    assign r = res[31:0]; // Assign the lower 32 bits of the result
    assign zero = (r == 32'b0); // Zero flag when result is all zeros
    assign negative = r[31]; // Negative flag based on the sign bit
    assign flag = (aluc == SLT) ? (a_signed < b_signed) :
                  (aluc == SLTU) ? (a < b) : 1'bz; // SLT and SLTU flag

    // Step 4: Always Block for ALU Operations
    always @(*) begin
        case (aluc)
            ADD:   res = {1'b0, a} + {1'b0, b}; // Ensure ADD handles carry
            ADDU:  res = {1'b0, a} + {1'b0, b}; // Ensure ADDU handles carry
            SUB:   res = {1'b0, a} - {1'b0, b}; // Ensure SUB handles carry
            SUBU:  res = {1'b0, a} - {1'b0, b}; // Ensure SUBU handles carry
            AND:   res = a & b;
            OR:    res = a | b;
            XOR:   res = a ^ b;
            NOR:   res = ~(a | b);
            SLT:   res = {31'b0, a_signed < b_signed}; // Result for SLT
            SLTU:  res = {31'b0, a < b};               // Result for SLTU
            SLL:   res = b << a[4:0]; // Ensure shift amount is correct
            SRL:   res = b >> a[4:0]; // Logical right shift
            SRA:   res = b >>> a[4:0]; // Arithmetic right shift
            SLLV:  res = b << a[4:0]; // Ensure SLLV uses a[4:0]
            SRLV:  res = b >> a[4:0];
            SRAV:  res = b >>> a[4:0];
            LUI:   res = {b[15:0], 16'b0}; // Correct LUI operation
            default: res = 33'bz; // Default high-impedance
        endcase
    end

    // Step 5: Carry and Overflow Flags
    assign carry = (aluc == ADD || aluc == ADDU || aluc == SUB || aluc == SUBU) ? res[32] : 1'b0; // Ensure carry for subtraction
    assign overflow = (aluc == ADD || aluc == SUB) ? 
                      ((a[31] & b[31] & ~r[31]) | (~a[31] & ~b[31] & r[31])) : 1'b0; // Ensure overflow calculation

endmodule