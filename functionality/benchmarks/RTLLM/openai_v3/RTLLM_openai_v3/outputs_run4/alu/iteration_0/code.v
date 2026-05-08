module alu (
    input [31:0] a, b,
    input [5:0] aluc,
    output reg [31:0] r,
    output reg zero, carry, negative, overflow, flag
);

    // Parameters for ALU operations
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

    // Internal variables
    reg [31:0] res; // Register to store the result of computation
    wire signed [31:0] signed_a = a; // Signed interpretation of input a
    wire signed [31:0] signed_b = b; // Signed interpretation of input b

    // Combinational logic for ALU operations
    always @(*) begin
        // Default assignments
        res = 32'bz; // Default to high-impedance if no operation matches
        carry = 0; // Default carry flag
        overflow = 0; // Default overflow flag
        flag = 0; // Default flag for SLT/SLTU

        // Select the operation based on the control signal aluc
        case (aluc)
            ADD: begin
                res = a + b; // Addition
                carry = (res < a); // Check for carry
                overflow = ((a[31] == b[31]) && (res[31] != a[31])); // Check for overflow
            end

            ADDU: begin
                res = a + b; // Unsigned addition
                carry = (res < a); // Check for carry
            end

            SUB: begin
                res = a - b; // Subtraction
                overflow = ((a[31] != b[31]) && (res[31] != a[31])); // Check for overflow
            end

            SUBU: begin
                res = a - b; // Unsigned subtraction
            end

            AND: res = a & b; // Bitwise AND
            OR: res = a | b; // Bitwise OR
            XOR: res = a ^ b; // Bitwise XOR
            NOR: res = ~(a | b); // Bitwise NOR

            SLT: begin
                res = (signed_a < signed_b) ? 1 : 0; // Set less than
                flag = res[0]; // Set flag for SLT
            end

            SLTU: begin
                res = (a < b) ? 1 : 0; // Unsigned set less than
                flag = res[0]; // Set flag for SLTU
            end

            SLL: res = b << a[4:0]; // Logical left shift
            SRL: res = b >> a[4:0]; // Logical right shift
            SRA: res = $signed(b) >>> a[4:0]; // Arithmetic right shift
            SLLV: res = b << a[4:0]; // Variable logical left shift
            SRLV: res = b >> a[4:0]; // Variable logical right shift
            SRAV: res = $signed(b) >>> a[4:0]; // Variable arithmetic right shift

            LUI: res = {b[15:0], 16'b0}; // Load upper immediate

            default: res = 32'bz; // High-impedance state for undefined opcodes
        endcase

        // Status flags
        zero = (res == 0); // Zero flag
        negative = res[31]; // Negative flag based on MSB
    end

    // Assign the result to the output
    assign r = res;

endmodule