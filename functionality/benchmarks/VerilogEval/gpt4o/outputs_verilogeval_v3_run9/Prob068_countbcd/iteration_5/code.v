module TopModule (
    input clk,
    input reset,
    output reg [2:0] ena,
    output reg [15:0] q
);

    // Define BCD digits as a 2D array
    reg [3:0] bcd [3:0]; // 4 BCD digits

    // Parameters for BCD
    parameter MAX_BCD_DIGIT = 4'd9;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Fix: Comprehensive Reset Logic - Reinitialize all BCD digits and enable signals
            bcd[0] <= 4'd0;
            bcd[1] <= 4'd0;
            bcd[2] <= 4'd0;
            bcd[3] <= 4'd0;
            ena <= 3'b000; // Reset enable signals to zero
        end else begin
            // Fix: Improved BCD Counting Logic to ensure proper carry and enable signals

            // Increment ones digit
            if (bcd[0] == MAX_BCD_DIGIT) begin
                bcd[0] <= 4'd0;
                ena[0] <= 1'b1; // Correctly enable tens digit
            end else begin
                bcd[0] <= bcd[0] + 4'd1;
                ena[0] <= 1'b0;
            end

            // Increment tens digit if ena[0] is set
            if (ena[0] && bcd[1] == MAX_BCD_DIGIT) begin
                bcd[1] <= 4'd0;
                ena[1] <= 1'b1; // Correctly enable hundreds digit
            end else if (ena[0]) begin
                bcd[1] <= bcd[1] + 4'd1;
                ena[1] <= 1'b0;
            end

            // Increment hundreds digit if ena[1] is set
            if (ena[1] && bcd[2] == MAX_BCD_DIGIT) begin
                bcd[2] <= 4'd0;
                ena[2] <= 1'b1; // Correctly enable thousands digit
            end else if (ena[1]) begin
                bcd[2] <= bcd[2] + 4'd1;
                ena[2] <= 1'b0;
            end

            // Increment thousands digit if ena[2] is set
            if (ena[2] && bcd[3] == MAX_BCD_DIGIT) begin
                bcd[3] <= 4'd0;
            end else if (ena[2]) begin
                bcd[3] <= bcd[3] + 4'd1;
            end
        end

        // Fix: Ensure Output Assignment correctly reflects BCD digits
        q <= {bcd[3], bcd[2], bcd[1], bcd[0]};
    end
endmodule