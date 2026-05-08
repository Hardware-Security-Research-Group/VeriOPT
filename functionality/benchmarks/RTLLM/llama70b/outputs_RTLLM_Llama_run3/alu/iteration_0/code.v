// Step 1: Define Parameters and Module Declaration
module alu(
    // Step 1: Define input ports
    input [31:0] a,
    input [31:0] b,
    input [5:0] aluc,
    // Step 1: Define output ports
    output [31:0] r,
    output zero,
    output carry,
    output negative,
    output overflow,
    output flag
);

// Step 1: Define parameters for control signals
parameter ADD = 6'b100000;
parameter ADDU = 6'b100001;
parameter SUB = 6'b100010;
parameter SUBU = 6'b100011;
parameter AND = 6'b100100;
parameter OR = 6'b100101;
parameter XOR = 6'b100110;
parameter NOR = 6'b100111;
parameter SLT = 6'b101010;
parameter SLTU = 6'b101011;
parameter SLL = 6'b000000;
parameter SRL = 6'b000010;
parameter SRA = 6'b000011;
parameter SLLV = 6'b000100;
parameter SRLV = 6'b000110;
parameter SRAV = 6'b000111;
parameter LUI = 6'b001111;

// Step 2: Assign Input Operands to Signed Wires
wire [31:0] a_signed;
assign a_signed = a;
wire [31:0] b_signed;
assign b_signed = b;

// Step 3: Determine Flag Output
// Step 3: Set flag output to '1' when operation is SLT or SLTU, and 'z' (high-impedance) otherwise
assign flag = (aluc == SLT || aluc == SLTU) ? 1'b1 : 1'bz;

// Step 4: Implement Zero Output
// Step 4: Set zero output to '1' when result is all zeros, and '0' otherwise
wire [31:0] res;
wire zero_wire;
assign zero_wire = (res == 32'd0) ? 1'b1 : 1'b0;
assign zero = zero_wire;

// Step 5: Implement Case Statement for Operations
// Step 5: Use case statement to perform appropriate operation based on control signal (aluc)
always @(*)
begin
    case(aluc)
        // Step 5: Handle arithmetic operations
        ADD: res = a + b;
        ADDU: res = {32{1'b0}} + a + b;
        SUB: res = a - b;
        SUBU: res = {32{1'b0}} + a - b;
        // Step 5: Handle logical operations
        AND: res = a & b;
        OR: res = a | b;
        XOR: res = a ^ b;
        NOR: res = ~(a | b);
        // Step 5: Handle comparison operations
        SLT: res = (a < b) ? 32'd1 : 32'd0;
        SLTU: res = ({32{1'b0}} + a < {32{1'b0}} + b) ? 32'd1 : 32'd0;
        // Step 5: Handle shift operations
        SLL: res = a << b[4:0];
        SRL: res = a >> b[4:0];
        SRA: res = {a[31], a[31:1]} >> b[4:0];
        SLLV: res = a << a[4:0];
        SRLV: res = a >> a[4:0];
        SRAV: res = {a[31], a[31:1]} >> a[4:0];
        // Step 5: Handle LUI operation
        LUI: res = {a[15:0], 16'd0};
        // Step 5: Handle invalid control signals
        default: res = 32'bz;
    endcase
end

// Step 6: Assign result to output port
assign r = res;

// Step 7: Implement Carry Output
// Step 7: Set carry output to '1' when carry occurs during operation
wire carry_wire;
assign carry_wire = (aluc == ADD || aluc == ADDU || aluc == SUB || aluc == SUBU) ? (res[31] != a[31]) : 1'b0;
assign carry = carry_wire;

// Step 8: Implement Negative Output
// Step 8: Set negative output to '1' when result is negative
assign negative = res[31];

// Step 9: Implement Overflow Output
// Step 9: Set overflow output to '1' when overflow occurs during operation
wire overflow_wire;
assign overflow_wire = (aluc == ADD || aluc == SUB) ? (a[31] == b[31] && a[31] != res[31]) : 1'b0;
assign overflow = overflow_wire;

endmodule