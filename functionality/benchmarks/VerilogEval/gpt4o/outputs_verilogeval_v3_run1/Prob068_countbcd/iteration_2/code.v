module TopModule (
    input clk,
    input reset,
    output reg [2:0] ena,
    output reg [15:0] q
);

// Declare registers for each BCD digit
reg [3:0] digit0, digit1, digit2, digit3;

// Clock and reset handling
always @(posedge clk) begin
    if (reset) begin
        // Initialize all digits to zero upon reset
        digit0 <= 4'd0;
        digit1 <= 4'd0;
        digit2 <= 4'd0;
        digit3 <= 4'd0;
        ena <= 3'b000;  // No enable signal active
    end else begin
        // Counter logic

        // Digit 0 (Ones Place)
        if (digit0 == 4'd9) begin
            digit0 <= 4'd0;
            ena[0] <= 1'b1; // Enable next digit increment
        end else begin
            digit0 <= digit0 + 1;
            ena[0] <= 1'b0; // Reset enable after use
        end

        // Digit 1 (Tens Place)
        if (ena[0]) begin
            if (digit1 == 4'd9) begin
                digit1 <= 4'd0;
                ena[1] <= 1'b1; // Enable next digit increment
            end else begin
                digit1 <= digit1 + 1;
                ena[1] <= 1'b0; // Reset enable after use
            end
        end

        // Digit 2 (Hundreds Place)
        if (ena[1]) begin
            if (digit2 == 4'd9) begin
                digit2 <= 4'd0;
                ena[2] <= 1'b1; // Enable next digit increment
            end else begin
                digit2 <= digit2 + 1;
                ena[2] <= 1'b0; // Reset enable after use
            end
        end

        // Digit 3 (Thousands Place)
        if (ena[2]) begin
            if (digit3 == 4'd9) begin
                digit3 <= 4'd0;
            end else begin
                digit3 <= digit3 + 1;
            end
        end
    end
end

// Output assignment
always @(*) begin
    q = {digit3, digit2, digit1, digit0}; // Concatenate digits to form output
end

endmodule