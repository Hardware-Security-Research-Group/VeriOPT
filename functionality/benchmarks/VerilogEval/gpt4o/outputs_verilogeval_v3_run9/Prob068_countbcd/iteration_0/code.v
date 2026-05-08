module TopModule (
    input clk,
    input reset,
    output reg [2:0] ena,
    output reg [15:0] q
);

    // Step 1: Define BCD digits as a 2D array
    reg [3:0] bcd [3:0]; // 4 BCD digits

    // Parameters for BCD
    parameter MAX_BCD_DIGIT = 4'd9;

    always @(posedge clk) begin
        if (reset) begin
            // Step 2: Reset Logic
            bcd[0] <= 4'd0;
            bcd[1] <= 4'd0;
            bcd[2] <= 4'd0;
            bcd[3] <= 4'd0;
            ena <= 3'b000; // Reset enable signals
        end else begin
            // Step 3: BCD Counting Logic
            // Increment ones digit
            if (bcd[0] == MAX_BCD_DIGIT) begin
                bcd[0] <= 4'd0;
                ena[0] <= 1'b1; // Enable tens digit
            end else begin
                bcd[0] <= bcd[0] + 4'd1;
                ena[0] <= 1'b0;
            end

            // Increment tens digit
            if (ena[0] && bcd[1] == MAX_BCD_DIGIT) begin
                bcd[1] <= 4'd0;
                ena[1] <= 1'b1; // Enable hundreds digit
            end else if (ena[0]) begin
                bcd[1] <= bcd[1] + 4'd1;
                ena[1] <= 1'b0;
            end

            // Increment hundreds digit
            if (ena[1] && bcd[2] == MAX_BCD_DIGIT) begin
                bcd[2] <= 4'd0;
                ena[2] <= 1'b1; // Enable thousands digit
            end else if (ena[1]) begin
                bcd[2] <= bcd[2] + 4'd1;
                ena[2] <= 1'b0;
            end

            // Increment thousands digit
            if (ena[2] && bcd[3] == MAX_BCD_DIGIT) begin
                bcd[3] <= 4'd0;
            end else if (ena[2]) begin
                bcd[3] <= bcd[3] + 4'd1;
            end
        end

        // Step 5: Output Assignment
        // Concatenate the BCD digits to form the output q
        q <= {bcd[3], bcd[2], bcd[1], bcd[0]};
    end
endmodule