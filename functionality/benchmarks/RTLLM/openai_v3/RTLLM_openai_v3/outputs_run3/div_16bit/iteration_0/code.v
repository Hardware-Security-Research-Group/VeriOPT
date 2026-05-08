module div_16bit (
    input [15:0] A,      // 16-bit dividend
    input [7:0] B,       // 8-bit divisor
    output reg [15:0] result,  // 16-bit quotient
    output reg [15:0] odd      // 16-bit remainder
);

    // Step 1.2: Declare necessary registers and wires
    reg [15:0] a_reg, temp_rem;
    reg [7:0] b_reg;
    reg [15:0] quotient;
    integer i;

    // Step 2.1: Combinational block for division operation
    always @(*) begin
        // Step 2.2: Assign input values to registers
        a_reg = A;  // Load dividend into register
        b_reg = B;  // Load divisor into register
        
        // Step 2.3: Initialize quotient and temporary remainder
        quotient = 16'd0;  // Initialize quotient to zero
        temp_rem = 16'd0;  // Initialize temp_rem to zero

        // Step 3.1: Loop through each bit of the dividend
        for (i = 15; i >= 0; i = i - 1) begin
            // Step 3.2: Shift temporary remainder and concatenate current bit of a_reg
            temp_rem = {temp_rem[14:0], a_reg[i]};
            
            // Compare temp_rem with b_reg
            if (temp_rem >= b_reg) begin
                temp_rem = temp_rem - b_reg; // Subtract divisor
                quotient[i] = 1;             // Set quotient bit
            end else begin
                quotient[i] = 0;             // Clear quotient bit
            end
        end

        // Step 4.1: Assign outputs
        result = quotient; // Assign calculated quotient to result
        odd = temp_rem;    // Assign final remainder to odd
    end

endmodule