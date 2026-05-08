module alu(
    input [31:0] a,    // First operand
    input [31:0] b,    // Second operand
    input [5:0] aluc,  // Control signal for operation selection
    output reg [31:0] r,  // Result of the ALU operation
    output wire zero,     // Zero flag
    output wire carry,    // Carry flag
    output wire negative, // Negative flag
    output wire overflow, // Overflow flag
    output reg flag       // Flag for SLT and SLTU
);

    // Step 1: Define Parameters for ALU Operations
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

    // Step 2: Declare Registers and Signed Wires
    reg [32:0] res;                // 33-bit register to handle carry
    wire signed [31:0] signed_a;   // Signed version of a
    wire signed [31:0] signed_b;   // Signed version of b
    assign signed_a = a;
    assign signed_b = b;

    // Step 3: Always Block for ALU Operations
    always @(*) begin
        case (aluc)
            ADD: begin
                // Perform addition
                res = {1'b0, a} + {1'b0, b};
                // Ensure carry and overflow are handled correctly
            end
            ADDU: begin
                // Perform unsigned addition
                res = {1'b0, a} + {1'b0, b};
                // Ensure carry is handled correctly
            end
            SUB: begin
                // Perform subtraction
                res = {1'b0, a} - {1'b0, b};
                // Ensure carry and overflow are handled correctly
            end
            SUBU: begin
                // Perform unsigned subtraction
                res = {1'b0, a} - {1'b0, b};
                // Ensure carry is handled correctly
            end
            AND: begin
                // Perform bitwise AND
                res = a & b;
            end
            OR: begin
                // Perform bitwise OR
                res = a | b;
            end
            XOR: begin
                // Perform bitwise XOR
                res = a ^ b;
            end
            NOR: begin
                // Perform bitwise NOR
                res = ~(a | b);
            end
            SLT: begin
                // Set flag for signed less than
                flag = (signed_a < signed_b) ? 1'b1 : 1'b0;
                res = {31'b0, flag};
            end
            SLTU: begin
                // Set flag for unsigned less than
                flag = (a < b) ? 1'b1 : 1'b0;
                res = {31'b0, flag};
            end
            SLL: begin
                // Perform logical left shift
                res = b << a[4:0];
            end
            SRL: begin
                // Perform logical right shift
                res = b >> a[4:0];
            end
            SRA: begin
                // Perform arithmetic right shift
                res = $signed(b) >>> a[4:0];
            end
            SLLV: begin
                // Perform variable logical left shift
                res = b << a[4:0];
            end
            SRLV: begin
                // Perform variable logical right shift
                res = b >> a[4:0];
            end
            SRAV: begin
                // Perform variable arithmetic right shift
                res = $signed(b) >>> a[4:0];
            end
            LUI: begin
                // Load upper immediate
                res = {b[15:0], 16'b0};
            end
            default: begin
                // Undefined operation
                res = 33'bz;
            end
        endcase
    end

    // Step 4: Assign Outputs
    assign r = res[31:0];                   // Assign result
    assign zero = (r == 32'b0) ? 1'b1 : 1'b0; // Zero flag
    assign negative = r[31];                // Negative flag
    assign carry = (aluc == ADD || aluc == ADDU || aluc == SUB || aluc == SUBU) ? res[32] : 1'b0; // Correct carry flag for addition and subtraction
    assign overflow = (aluc == ADD || aluc == SUB) && 
                      ((signed_a[31] == signed_b[31]) && (signed_a[31] != r[31])) ? 1'b1 : 1'b0; // Correct overflow

endmodule