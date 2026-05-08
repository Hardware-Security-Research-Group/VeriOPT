module TopModule (
    input clk,
    input reset,
    output reg [2:0] ena,
    output reg [15:0] q
);

// Declare registers for each BCD digit
reg [3:0] digit0; // Ones digit
reg [3:0] digit1; // Tens digit
reg [3:0] digit2; // Hundreds digit
reg [3:0] digit3; // Thousands digit

// Implement synchronous reset logic
always @(posedge clk) begin
    if (reset) begin
        // Fix: Reset all digits to 0 on synchronous reset
        digit0 <= 4'b0000;
        digit1 <= 4'b0000;
        digit2 <= 4'b0000;
        digit3 <= 4'b0000;
        // Reset enable signals
        ena <= 3'b000;
    end else begin
        // Counter logic
        // Increment digit0 (ones digit)
        if (digit0 == 4'b1001) begin
            digit0 <= 4'b0000;
            // Increment digit1 (tens digit) if digit0 overflows
            if (digit1 == 4'b1001) begin
                digit1 <= 4'b0000;
                ena[0] <= 1'b1; // Fix: Set enable for digit1
                // Increment digit2 (hundreds digit) if digit1 overflows
                if (digit2 == 4'b1001) begin
                    digit2 <= 4'b0000;
                    ena[1] <= 1'b1; // Fix: Set enable for digit2
                    // Increment digit3 (thousands digit) if digit2 overflows
                    if (digit3 == 4'b1001) begin
                        digit3 <= 4'b0000;
                        ena[2] <= 1'b1; // Fix: Set enable for digit3
                    end else begin
                        digit3 <= digit3 + 1'b1;
                        ena[2] <= 1'b0; // Reset enable for digit3
                    end
                end else begin
                    digit2 <= digit2 + 1'b1;
                    ena[1] <= 1'b0; // Reset enable for digit2
                end
            end else begin
                digit1 <= digit1 + 1'b1;
                ena[0] <= 1'b0; // Reset enable for digit1
            end
        end else begin
            digit0 <= digit0 + 1'b1;
        end
    end
    // Update output q with the concatenated BCD digits
    q <= {digit3, digit2, digit1, digit0};
end

endmodule