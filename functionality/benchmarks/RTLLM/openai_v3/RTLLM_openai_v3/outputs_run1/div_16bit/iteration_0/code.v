module div_16bit (
    input [15:0] A,   // 16-bit dividend
    input [7:0] B,    // 8-bit divisor
    output reg [15:0] result, // 16-bit quotient
    output reg [15:0] odd     // 16-bit remainder
);

    // Internal registers
    reg [15:0] a_reg;        // Register to hold the dividend
    reg [7:0] b_reg;         // Register to hold the divisor
    reg [15:0] remainder;    // Register to hold the current remainder
    reg [15:0] quotient;     // Register to hold the current quotient
    reg [15:0] temp;         // Temporary register for calculations
    integer i;               // Loop iteration variable

    // Step 2: Combinational always block for initial setup
    always @(*) begin
        // Load the dividend and divisor into registers
        a_reg = A;
        b_reg = B;
    end

    // Step 3: Combinational always block for division process
    always @(*) begin
        // Initialize remainder with the dividend
        remainder = a_reg;
        // Initialize quotient to zero
        quotient = 16'b0;

        // Loop through each bit of the dividend
        for (i = 15; i >= 0; i = i - 1) begin
            // Step 3a: Extract higher bits of remainder matching b_reg width
            temp = {remainder[15-i:8-i], 8'b0} >> 8-i; // Align bits for comparison

            // Step 3b: Compare extracted bits with divisor
            if (temp >= b_reg) begin
                // Step 3c: If remainder bits are greater or equal
                quotient[i] = 1'b1;  // Set the corresponding bit in quotient
                remainder = temp - b_reg; // Update remainder
            end else begin
                // Step 3d: If remainder bits are less, continue
                remainder = temp;  // Keep the remainder as is
            end

            // Step 3e: Shift remainder and concatenate next bit
            remainder = {remainder[14:0], a_reg[15-i]};
        end
    end

    // Step 4: Output assignment
    assign result = quotient; // Assign computed quotient to result
    assign odd = remainder;   // Assign computed remainder to odd

endmodule