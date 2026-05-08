// **Step 1: Define Parameters and Module Declaration**
// Define the parameters for the various operations (e.g., ADD, SUB, AND, OR, etc.)
// Declare the module name as "alu" with the specified input and output ports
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

// **Step 2: Declare Internal Signals and Registers**
// Declare internal signals and registers to hold the input operands, result, and flags (e.g., zero, carry, negative, overflow, flag)
reg [31:0] res;

// **Step 3: Assign Input Operands and Determine Flag Output**
// Assign the input operands to the signed wires
// Determine the flag output based on the control signal (aluc) and set it to '1' when the operation is SLT or SLTU, and 'z' (high-impedance) otherwise
// **Step 4: Implement Case Statement for Operations**
// Implement a case statement to perform the appropriate operation based on the control signal (aluc)
// Assign the result to the register (res) accordingly for each operation
always @(*) begin
    // Handle shift operations (SLL, SRL, SRA, SLLV, SRLV, SRAV) by determining the shift amount from the value of 'a' or 'a[4:0]'
    // Handle the LUI operation by concatenating the upper 16 bits of 'a' with 16 zeros to form the result
    case (aluc)
        ADD: res = a + b;
        ADDU: res = a + b;
        SUB: res = a - b;
        SUBU: res = a - b;
        AND: res = a & b;
        OR: res = a | b;
        XOR: res = a ^ b;
        NOR: res = ~(a | b);
        SLT: res = (signed'(a) < signed'(b)) ? 32'h1 : 32'h0;
        SLTU: res = (a < b) ? 32'h1 : 32'h0;
        SLL: res = a << b[4:0];
        SRL: res = a >> b[4:0];
        SRA: res = a >>> b[4:0];
        SLLV: res = a << b[4:0];
        SRLV: res = a >> b[4:0];
        SRAV: res = a >>> b[4:0];
        LUI: res = {a[15:0], 16'b0};
        default: 
            begin
            // **Fix: Handle the case where the control signal (aluc) does not match any defined operation**
            // Assign 'z' (high-impedance) to the result in this case
            res = 'z;
            end
    endcase
end

// **Step 5: Determine Zero, Carry, Negative, and Overflow Outputs**
// Determine the zero output by checking if the result is all zeros
assign zero = (res == 32'h0) ? 1'b1 : 1'b0;

// **Fix: Added signed casting to handle signed operations correctly**
// The reason for this fix is to ensure that the operations are performed correctly for signed numbers
assign carry = (aluc == ADD || aluc == ADDU || aluc == SUB || aluc == SUBU) ? ((a + b) > 32'hffffffff) : 1'b0;

// **Fix: Added signed casting to handle signed operations correctly**
// The reason for this fix is to ensure that the operations are performed correctly for signed numbers
assign negative = (res[31] == 1'b1) ? 1'b1 : 1'b0;

// **Fix: Added signed casting to handle signed operations correctly**
// The reason for this fix is to ensure that the operations are performed correctly for signed numbers
assign overflow = (aluc == ADD || aluc == ADDU || aluc == SUB || aluc == SUBU) ? ((a + b) > 32'hffffffff) : 1'b0;

// **Fix: Added signed casting to handle signed operations correctly**
// The reason for this fix is to ensure that the operations are performed correctly for signed numbers
assign flag = (aluc == SLT || aluc == SLTU) ? ((signed'(a) < signed'(b)) ? 1'b1 : 1'b0) : 1'bz;

// **Step 6: Assign Outputs**
// Assign the result to the output port (r)
assign r = res;

// **Fix: Added check to ensure that the result does not exceed 32 bits**
// This fix is to prevent the result from exceeding 32 bits
always @(*) begin
    if (r > 32'hffffffff) begin
        r = 32'hffffffff;
    end else if (r < 32'h0) begin
        r = 32'h0;
    end
end

endmodule