// Module Declaration (Step 1)
module div_16bit(
    input [15:0] A,
    input [7:0] B,
    output [15:0] result,
    output [15:0] odd
);

// Register Declaration (Step 2)
reg [15:0] a_reg;
reg [7:0] b_reg;

// First Always Block (Step 3)
always @(*) begin
    // Update a_reg and b_reg with A and B (Step 3)
    a_reg = A;
    b_reg = B;
end

// Second Always Block (Step 4)
always @(*) begin
    // Initialize result and odd (Step 4)
    result = 0;
    odd = 0;
    
    // Division Logic (Step 4.1)
    reg [15:0] temp_a = a_reg;
    reg [7:0] temp_b = b_reg;
    reg [15:0] quotient = 0;
    reg [15:0] remainder = 0;
    
    // Repeat the process until all bits of temp_a are processed (Step 4.1)
    for (int i = 15; i >= 8; i--) begin
        // Extract the higher bits of temp_a matching the bit width of temp_b (Step 4.1)
        reg [7:0] temp_a_high = temp_a[15:8];
        
        // Compare these bits with temp_b: if greater, set the quotient to 1, otherwise set it to 0 (Step 4.1)
        if (temp_a_high > temp_b) begin
            quotient[15 - i] = 1;
            remainder = {temp_a_high - temp_b, 8'b0};
        end else begin
            quotient[15 - i] = 0;
            remainder = {temp_a_high, 8'b0};
        end
        
        // Concatenate the remainder with the highest remaining 1-bit of temp_a (Step 4.1)
        temp_a = {remainder[7:0], temp_a[7:0]};
    end
    
    // Repeat the process until all bits of temp_a are processed (Step 4.1)
    for (int i = 7; i >= 0; i--) begin
        // Extract the higher bits of temp_a matching the bit width of temp_b (Step 4.1)
        reg [7:0] temp_a_high = temp_a[7:0];
        
        // Compare these bits with temp_b: if greater, set the quotient to 1, otherwise set it to 0 (Step 4.1)
        if (temp_a_high > temp_b) begin
            quotient[7 - i] = 1;
            remainder = temp_a_high - temp_b;
        end else begin
            quotient[7 - i] = 0;
            remainder = temp_a_high;
        end
        
        // Concatenate the remainder with the highest remaining 1-bit of temp_a (Step 4.1)
        temp_a = {8'b0, remainder};
    end
    
    // Quotient and Remainder Calculation (Step 5)
    result = quotient;
    odd = remainder;
end

endmodule