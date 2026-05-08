// Step 1: Define Parameters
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

// Step 2: Declare Input and Output Ports
module alu(
    input [31:0] a, // Step 2: Input port a
    input [31:0] b, // Step 2: Input port b
    input [5:0] aluc, // Step 2: Input port aluc
    output [31:0] r, // Step 2: Output port r
    output zero, // Step 2: Output port zero
    output carry, // Step 2: Output port carry
    output negative, // Step 2: Output port negative
    output overflow, // Step 2: Output port overflow
    output flag // Step 2: Output port flag
);

// Step 3: Assign Input Operands to Signed Wires
reg signed [31:0] a_signed; // Step 3: Assign input operand a to signed wire
reg signed [31:0] b_signed; // Step 3: Assign input operand b to signed wire
always @(*) begin // Step 3: Continuous assignment
    a_signed = a; // Step 3: Assign a to a_signed
    b_signed = b; // Step 3: Assign b to b_signed
end

// Step 4: Define the Flag Output
reg flag_reg; // Step 4: Define flag register
always @(*) begin // Step 4: Continuous assignment
    case (aluc) // Step 4: Check aluc for SLT and SLTU
        SLT, SLTU: flag_reg = (a_signed < b_signed) ? 1'b1 : 1'b0; // Step 4: Set flag_reg for SLT and SLTU
        default: flag_reg = 1'bz; // Step 4: Set flag_reg to high-impedance for other operations
    endcase
end

// Step 5: Define the Zero Output
reg zero_reg; // Step 5: Define zero register
always @(*) begin // Step 5: Continuous assignment
    case (aluc) // Step 5: Check aluc for operations
        ADD, ADDU, SUB, SUBU, AND, OR, XOR, NOR, SLL, SRL, SRA, SLLV, SRLV, SRAV, LUI: zero_reg = (a + b == 0) ? 1'b1 : 1'b0; // Step 5: Set zero_reg for operations
        default: zero_reg = 1'bz; // Step 5: Set zero_reg to high-impedance for other operations
    endcase
end

// Step 6: Implement the ALU Logic
reg [31:0] res; // Step 6: Define result register
always @(*) begin // Step 6: Continuous assignment
    case (aluc) // Step 6: Check aluc for operations
        ADD: res = a + b; // Step 6: Perform ADD operation
        ADDU: res = a + b; // Step 6: Perform ADDU operation
        SUB: res = a - b; // Step 6: Perform SUB operation
        SUBU: res = a - b; // Step 6: Perform SUBU operation
        AND: res = a & b; // Step 6: Perform AND operation
        OR: res = a | b; // Step 6: Perform OR operation
        XOR: res = a ^ b; // Step 6: Perform XOR operation
        NOR: res = ~(a | b); // Step 6: Perform NOR operation
        SLT: res = (a_signed < b_signed) ? 1 : 0; // Step 6: Perform SLT operation
        SLTU: res = (a < b) ? 1 : 0; // Step 6: Perform SLTU operation
        SLL: res = a << b[4:0]; // Step 6: Perform SLL operation
        SRL: res = a >> b[4:0]; // Step 6: Perform SRL operation
        SRA: res = a >>> b[4:0]; // Step 6: Perform SRA operation
        SLLV: res = a << b[4:0]; // Step 6: Perform SLLV operation
        SRLV: res = a >> b[4:0]; // Step 6: Perform SRLV operation
        SRAV: res = a >>> b[4:0]; // Step 6: Perform SRAV operation
        LUI: res = {a[15:0], 16'b0}; // Step 6: Perform LUI operation
        default: res = 32'bz; // Step 6: Set res to high-impedance for other operations
    endcase
end

// Step 7: Handle Shift Operations
// Handled in Step 6

// Step 8: Handle LUI Operation
// Handled in Step 6

// Step 9: Handle Default Case
// Handled in Step 6

// Step 10: Output Assignments
assign r = res; // Step 10: Assign res to output r
assign zero = zero_reg; // Step 10: Assign zero_reg to output zero
assign carry = (a[31] == b[31] && res[31] != a[31]) ? 1'b1 : 1'b0; // Step 10: Assign carry
assign negative = res[31]; // Step 10: Assign negative
assign overflow = (a[31] == b[31] && res[31] != a[31]) ? 1'b1 : 1'b0; // Step 10: Assign overflow
assign flag = flag_reg; // Step 10: Assign flag_reg to output flag

endmodule