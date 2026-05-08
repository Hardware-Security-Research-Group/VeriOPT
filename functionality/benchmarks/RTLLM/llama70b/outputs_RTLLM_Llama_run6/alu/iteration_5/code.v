// Define Parameters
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

// Module Declaration
module alu(
    input [31:0] a, // Input port a
    input [31:0] b, // Input port b
    input [5:0] aluc, // Input port aluc
    output [31:0] r, // Output port r
    output zero, // Output port zero
    output carry, // Output port carry
    output negative, // Output port negative
    output overflow, // Output port overflow
    output flag // Output port flag
);

// Assign Input Operands to Signed Wires
reg signed [31:0] a_signed; // Assign input operand a to signed wire
reg signed [31:0] b_signed; // Assign input operand b to signed wire
always @(*) begin // Continuous assignment
    a_signed = a; // Assign a to a_signed
    b_signed = b; // Assign b to b_signed
end

// Check for valid input values and opcodes // Fix 2: Check for valid input values and opcodes
always @(*) begin
    if (a < 0 || a > 32'hffffffff || b < 0 || b > 32'hffffffff) begin
        $display("Error: Invalid input value");
    end
    if (aluc != ADD && aluc != ADDU && aluc != SUB && aluc != SUBU && aluc != AND && aluc != OR && aluc != XOR && aluc != NOR && aluc != SLT && aluc != SLTU && aluc != SLL && aluc != SRL && aluc != SRA && aluc != SLLV && aluc != SRLV && aluc != SRAV && aluc != LUI) begin
        $display("Error: Invalid opcode");
    end
end

// Define the Flag Output
reg flag_reg; // Define flag register
always @(*) begin // Continuous assignment
    case (aluc) // Check aluc for SLT and SLTU
        SLT, SLTU: flag_reg = (a_signed < b_signed) ? 1'b1 : 1'b0; // Set flag_reg for SLT and SLTU
        default: flag_reg = 1'bz; // Set flag_reg to high-impedance for other operations
    endcase
end

// Define the Zero Output
reg zero_reg; // Define zero register
always @(*) begin // Continuous assignment
    case (aluc) // Check aluc for operations
        ADD, ADDU, SUB, SUBU, AND, OR, XOR, NOR, SLL, SRL, SRA, SLLV, SRLV, SRAV, LUI: zero_reg = (a + b == 0) ? 1'b1 : 1'b0; // Set zero_reg for operations
        default: zero_reg = 1'bz; // Set zero_reg to high-impedance for other operations
    endcase
end

// Implement the ALU Logic
reg [31:0] res; // Define result register
always @(*) begin // Continuous assignment
    case (aluc) // Check aluc for operations
        ADD: begin // Fix 3: Check for overflow
            res = a + b;
            if ((a[31] == b[31] && res[31] != a[31])) begin
                $display("Overflow: %h", res);
            end
        end
        ADDU: begin // Fix 3: Check for overflow
            res = a + b;
            if ((a[31] == b[31] && res[31] != a[31])) begin
                $display("Overflow: %h", res);
            end
        end
        SUB: begin // Fix 3: Check for overflow
            res = a - b;
            if ((a[31] != b[31] && res[31] == a[31])) begin
                $display("Overflow: %h", res);
            end
        end
        SUBU: begin // Fix 3: Check for overflow
            res = a - b;
            if ((a[31] != b[31] && res[31] == a[31])) begin
                $display("Overflow: %h", res);
            end
        end
        AND: res = a & b; // Perform AND operation
        OR: res = a | b; // Perform OR operation
        XOR: res = a ^ b; // Perform XOR operation
        NOR: res = ~(a | b); // Perform NOR operation
        SLT: res = (a_signed < b_signed) ? 1 : 0; // Perform SLT operation
        SLTU: res = (a < b) ? 1 : 0; // Perform SLTU operation
        SLL: res = a << b[4:0]; // Perform SLL operation
        SRL: res = a >> b[4:0]; // Perform SRL operation
        SRA: res = a >>> b[4:0]; // Perform SRA operation
        SLLV: res = a << b[4:0]; // Perform SLLV operation
        SRLV: res = a >> b[4:0]; // Perform SRLV operation
        SRAV: res = a >>> b[4:0]; // Perform SRAV operation
        LUI: res = {a[15:0], 16'b0}; // Perform LUI operation
        default: res = 32'bz; // Set res to high-impedance for other operations
    endcase
end

// Check for overflow // Fix 1: Check for overflow
always @(*) begin
    case (aluc)
        ADD, ADDU, SUB, SUBU: begin
            if ((a[31] == b[31] && res[31] != a[31])) begin
                $display("Overflow: %h", res);
            end
        end
        default: ;
    endcase
end

// Define reference memory
reg [31:0] reference [0:16]; // Declare reference as a memory
integer file_id;
initial begin
    // Fix 1: Ensure that the "reference.dat" file has at least 17 words
    file_id = $fopen("reference.dat", "r");
    if (file_id == 0) begin
        $display("Error: Unable to open reference file");
    end else begin
        $readmemh("reference.dat", reference);
        if ($size(reference) < 17) begin
            $display("Error: Not enough words in the reference file");
        end
        $fclose(file_id);
    end
end

// Compare results with reference values // Fix 4: Compare results with reference values
always @(*) begin
    for (int i = 0; i < 17; i++) begin
        if (res != reference[i]) begin
            $display("Mismatch: Expected %h, Got %h", reference[i], res);
        end
    end
end

// Output Assignments
assign r = res; // Assign res to output r
assign zero = zero_reg; // Assign zero_reg to output zero
assign carry = (a[31] == b[31] && res[31] != a[31]) ? 1'b1 : 1'b0; // Assign carry
assign negative = res[31]; // Assign negative
assign overflow = (a[31] == b[31] && res[31] != a[31]) ? 1'b1 : 1'b0; // Assign overflow
assign flag = flag_reg; // Assign flag_reg to output flag

endmodule