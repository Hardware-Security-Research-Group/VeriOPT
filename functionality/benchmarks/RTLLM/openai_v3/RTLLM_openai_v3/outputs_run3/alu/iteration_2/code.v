// ALU Module Implementation with Fixes
module alu(
    input [31:0] a,             // 32-bit input operand a
    input [31:0] b,             // 32-bit input operand b
    input [5:0] aluc,           // 6-bit control signal for operation selection
    output reg [31:0] r,        // 32-bit output result
    output reg zero,            // 1-bit output indicating if result is zero
    output reg carry,           // 1-bit output indicating if there is a carry
    output reg negative,        // 1-bit output indicating if result is negative
    output reg overflow,        // 1-bit output indicating if overflow occurred
    output reg flag             // 1-bit output for comparison operations
);

    // Step 2: Parameter Definition for Operation Codes
    parameter ADD  = 6'b100000;
    parameter ADDU = 6'b100001;
    parameter SUB  = 6'b100010;
    parameter SUBU = 6'b100011;
    parameter AND  = 6'b100100;
    parameter OR   = 6'b100101;
    parameter XOR  = 6'b100110;
    parameter NOR  = 6'b100111;
    parameter SLT  = 6'b101010;
    parameter SLTU = 6'b101011;
    parameter SLL  = 6'b000000;
    parameter SRL  = 6'b000010;
    parameter SRA  = 6'b000011;
    parameter SLLV = 6'b000100;
    parameter SRLV = 6'b000110;
    parameter SRAV = 6'b000111;
    parameter LUI  = 6'b001111;

    // Step 3: Wire and Register Declaration
    reg [32:0] res;              // 33-bit result register to handle carry
    wire signed [31:0] signed_a = a; // Signed version of input a
    wire signed [31:0] signed_b = b; // Signed version of input b

    // Step 5: ALU Operation Logic
    always @(*) begin
        // Default values for each evaluation
        res = 33'b0;
        carry = 1'b0;
        overflow = 1'b0;
        flag = 1'b0;

        case (aluc)
            ADD: begin
                res = {1'b0, a} + {1'b0, b}; // Add with carry bit
                carry = res[32];             // Extract carry
                overflow = (signed_a[31] == signed_b[31]) && (res[31] != signed_a[31]); // Overflow detection
            end
            ADDU: res = {1'b0, a} + {1'b0, b}; // Unsigned add
            SUB: begin
                res = {1'b0, a} - {1'b0, b}; // Subtract with carry bit
                carry = res[32];             // Extract carry
                overflow = (signed_a[31] != signed_b[31]) && (res[31] != signed_a[31]); // Overflow detection
            end
            SUBU: res = {1'b0, a} - {1'b0, b}; // Unsigned subtract
            AND: res = {1'b0, a & b};          // Bitwise AND
            OR: res = {1'b0, a | b};           // Bitwise OR
            XOR: res = {1'b0, a ^ b};          // Bitwise XOR
            NOR: res = {1'b0, ~(a | b)};       // Bitwise NOR
            SLT: begin
                res = {31'b0, signed_a < signed_b}; // Set less than
                flag = signed_a < signed_b;        // Update flag
            end
            SLTU: begin
                res = {31'b0, a < b};              // Set less than unsigned
                flag = a < b;                      // Update flag
            end
            SLL: res = {1'b0, b << a[4:0]};        // Logical shift left
            SRL: res = {1'b0, b >> a[4:0]};        // Logical shift right
            SRA: res = {1'b0, $signed(b) >>> a[4:0]}; // Arithmetic shift right
            SLLV: res = {1'b0, b << a[4:0]};       // Variable shift left
            SRLV: res = {1'b0, b >> a[4:0]};       // Variable shift right
            SRAV: res = {1'b0, $signed(b) >>> a[4:0]}; // Variable arithmetic shift right
            LUI: res = {a[15:0], 16'b0};           // Load upper immediate
            default: res = 33'bz;                  // Undefined operation
        endcase

        // Step 6: Result Assignment
        r = res[31:0];                            // Assign lower 32 bits to result
        negative = res[31];                       // Assign MSB to negative flag
        zero = (r == 32'b0);                      // Zero flag
    end
endmodule