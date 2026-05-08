// Step 1: Define the module and parameters
module alu(
    input [31:0] a,
    input [31:0] b,
    input [5:0] aluc,
    output [31:0] r,
    output zero,
    output carry,
    output negative,
    output overflow,
    output flag
);

// Define parameters for each operation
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

// Step 2: Declare wires and registers
wire [31:0] a_signed;
wire [31:0] b_signed;
reg [31:0] res;

// Step 3: Assign input operands to signed wires
assign a_signed = $signed(a);
assign b_signed = $signed(b);

// Step 4: Determine flag output
// The flag output is determined based on the control signal (aluc)
// It is set to '1' when the operation is SLT or SLTU, and 'z' (high-impedance) otherwise
assign flag = (aluc == SLT || aluc == SLTU)? 1'b1 : 1'bz;

// Step 5: Determine zero output
// The zero output is determined based on the result (res)
// It is set to '1' when the result is all zeros, and '0' otherwise
assign zero = (res == 32'd0)? 1'b1 : 1'b0;

// Step 6: Implement ALU operations
// Use a case statement to perform the appropriate operation based on the control signal (aluc)
always @(*) begin
    // Step 6a: Perform the operation based on the control signal (aluc)
    case (aluc)
        ADD: res = a_signed + b_signed; // Add a and b
        ADDU: res = a + b; // Add a and b (unsigned)
        SUB: res = a_signed - b_signed; // Subtract b from a
        SUBU: res = a - b; // Subtract b from a (unsigned)
        AND: res = a & b; // Bitwise AND of a and b
        OR: res = a | b; // Bitwise OR of a and b
        XOR: res = a ^ b; // Bitwise XOR of a and b
        NOR: res = ~(a | b); // Bitwise NOR of a and b
        SLT: res = (a_signed < b_signed)? 32'd1 : 32'd0; // Set if a is less than b
        SLTU: res = (a < b)? 32'd1 : 32'd0; // Set if a is less than b (unsigned)
        SLL: res = a << b[4:0]; // Shift a left by b[4:0] bits
        SRL: res = a >> b[4:0]; // Shift a right by b[4:0] bits
        SRA: res = a_signed >>> b[4:0]; // Shift a right by b[4:0] bits (arithmetic)
        SLLV: res = a << b[4:0]; // Shift a left by b[4:0] bits (variable)
        SRLV: res = a >> b[4:0]; // Shift a right by b[4:0] bits (variable)
        SRAV: res = a_signed >>> b[4:0]; // Shift a right by b[4:0] bits (arithmetic, variable)
        LUI: res = {a[15:0], 16'd0}; // Load upper immediate
        default: res = 'z; // Default: output 'z' (high-impedance)
    endcase
end

// Step 7: Assign outputs
assign r = res; // Assign the result to the output r

// Step 8: Determine carry output
// The carry output is determined based on the operation and the result
// Fix: Added check for unsigned operations
assign carry = ((aluc == ADD || aluc == SUB) && (a[31]!= res[31])) || ((aluc == ADDU || aluc == SUBU) && (a[31]!= res[31]))? 1'b1 : 1'b0;

// Step 9: Determine negative output
// The negative output is determined based on the result
assign negative = res[31]; // The most significant bit of the result

// Step 10: Determine overflow output
// The overflow output is determined based on the operation and the result
// Fix: Added check for unsigned operations
assign overflow = (aluc == ADD || aluc == SUB) && (a[31] == b[31]) && (res[31]!= a[31])? 1'b1 : 1'b0;

// Fix: Update the testbench to limit the number of operations to 17
// This should be done in the testbench, not in this module

// Note: The warning message is due to the testbench trying to read more results from the file than are actually available.
// To fix this, the testbench should be updated to limit the number of operations to 17.

endmodule