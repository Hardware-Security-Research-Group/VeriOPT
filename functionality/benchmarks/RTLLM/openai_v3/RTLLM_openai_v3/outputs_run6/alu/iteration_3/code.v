module alu(
    input [31:0] a,               // 32-bit input operand
    input [31:0] b,               // 32-bit input operand
    input [5:0] aluc,             // 6-bit control signal
    output reg [31:0] r,          // 32-bit result
    output reg zero,              // Zero flag
    output reg carry,             // Carry flag
    output reg negative,          // Negative flag
    output reg overflow,          // Overflow flag
    output reg flag               // Flag for SLT and SLTU
);

    // Step 1: Define parameters for ALU operations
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

    // Step 2: Declare intermediate registers and wires
    reg [31:0] res;                  // Intermediate result register
    wire signed [31:0] a_signed = a; // Signed interpretation of 'a'
    wire signed [31:0] b_signed = b; // Signed interpretation of 'b'

    // Step 3: Implement combinational logic for ALU operations
    always @(*) begin
        // Default values
        res = 32'bz;   // High-impedance for undefined operations
        carry = 0;
        overflow = 0;
        flag = 0;

        case (aluc)
            // Arithmetic Operations
            ADD:   begin
                {carry, res} = a + b; // Calculate carry out
                // Fix: Correctly determine overflow for addition
                overflow = ((a[31] == b[31]) && (res[31] != a[31]));
            end
            ADDU:  res = a + b;
            SUB:   begin
                {carry, res} = a - b; // Calculate carry out
                // Fix: Correctly determine overflow for subtraction
                overflow = ((a[31] != b[31]) && (res[31] != a[31]));
            end
            SUBU:  res = a - b;

            // Logical Operations
            AND:   res = a & b;
            OR:    res = a | b;
            XOR:   res = a ^ b;
            NOR:   res = ~(a | b);

            // Comparison Operations
            SLT:   begin
                res = (a_signed < b_signed) ? 32'd1 : 32'd0;
                flag = res[0];
            end
            SLTU:  begin
                res = (a < b) ? 32'd1 : 32'd0;
                flag = res[0];
            end

            // Shift Operations
            SLL:   res = b << a[4:0];
            SRL:   res = b >> a[4:0];
            SRA:   res = b >>> a[4:0];
            SLLV:  res = b << a[4:0];
            SRLV:  res = b >> a[4:0];
            SRAV:  res = b >>> a[4:0];

            // Load Upper Immediate
            LUI:   res = {b[15:0], 16'b0};

            default: res = 32'b0; // Fix: Set default result to zero instead of high-impedance
        endcase

        // Step 4: Calculate flags
        zero = (res == 32'b0) ? 1 : 0;             // Zero flag
        negative = res[31];                        // Negative flag
    end

    // Assign final outputs
    assign r = res; // Result

endmodule