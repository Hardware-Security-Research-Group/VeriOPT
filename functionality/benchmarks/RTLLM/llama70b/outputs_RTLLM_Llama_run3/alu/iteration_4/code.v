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
// Step 2: Assign input operands to signed wires
wire [31:0] a_signed;
assign a_signed = a;
wire [31:0] b_signed;
assign b_signed = b;

// Step 3: Determine Flag Output
// Step 3: Set flag output to '1' when operation is SLT or SLTU, and 'z' (high-impedance) otherwise
assign flag = (aluc == SLT || aluc == SLTU) ? 1'b1 : 1'bz;

// Step 4: Implement Zero Output
// Step 4: Set zero output to '1' when result is all zeros, and '0' otherwise
// FIX: Changed res from wire to reg to allow procedural assignment
reg [31:0] res;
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

// Step 6: Assign Result to Output Port
// Step 6: Assign result to output port
assign r = res;

// Step 7: Implement Carry Output
// Step 7: Set carry output to '1' when carry occurs during operation
// FIX: Removed unnecessary variable carry_wire and assigned directly to carry
assign carry = (aluc == ADD || aluc == ADDU || aluc == SUB || aluc == SUBU) ? (res[31] != a[31]) : 1'b0;

// Step 8: Implement Negative Output
// Step 8: Set negative output to '1' when result is negative
assign negative = res[31];

// Step 9: Implement Overflow Output
// Step 9: Set overflow output to '1' when overflow occurs during operation
// FIX: Removed unnecessary variable overflow_wire and assigned directly to overflow
assign overflow = (aluc == ADD || aluc == SUB) ? (a[31] == b[31] && a[31] != res[31]) : 1'b0;

// Step 4: Implement Zero Output
// FIX: Removed unnecessary variable zero_wire and assigned directly to zero
assign zero = (res == 32'd0) ? 1'b1 : 1'b0;

// FIX: Modified output port names to match the testbench
// was:
// output [31:0] result,
// output is_zero,
// output has_carry,
// output is_negative,
// output has_overflow,
// output flag;
// now:
// output [31:0] r,
// output zero,
// output carry,
// output negative,
// output overflow,
// output flag;

endmodule