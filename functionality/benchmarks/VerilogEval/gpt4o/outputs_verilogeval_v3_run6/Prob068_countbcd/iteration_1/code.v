module TopModule (
    input clk,
    input reset,
    output reg [2:0] ena,
    output reg [15:0] q
);

    // Parameters for digit width and number of digits
    parameter DIGIT_WIDTH = 4;
    parameter NUM_DIGITS = 4;
    
    // Internal registers to store each BCD digit
    reg [DIGIT_WIDTH-1:0] digit[NUM_DIGITS-1:0];

    // Implementation Step 3: BCD Counting Logic
    always @(posedge clk) begin
        // Implementation Step 4: Reset Logic
        if (reset) begin
            // Initialize all digits to 0
            digit[0] <= 4'd0;
            digit[1] <= 4'd0;
            digit[2] <= 4'd0;
            digit[3] <= 4'd0;
            ena <= 3'b000;
        end else begin
            // Increment the ones digit
            if (digit[0] == 4'd9) begin
                digit[0] <= 4'd0;
                // Fix: Set enable for tens digit
                ena[0] <= 1'b1;
                if (digit[1] == 4'd9) begin
                    digit[1] <= 4'd0;
                    // Fix: Set enable for hundreds digit
                    ena[1] <= 1'b1;
                    if (digit[2] == 4'd9) begin
                        digit[2] <= 4'd0;
                        // Fix: Set enable for thousands digit
                        ena[2] <= 1'b1;
                        if (digit[3] == 4'd9) begin
                            digit[3] <= 4'd0;
                        end else begin
                            digit[3] <= digit[3] + 4'd1;
                            // Fix: Reset enable after increment
                            ena[2] <= 1'b0;
                        end
                    end else begin
                        digit[2] <= digit[2] + 4'd1;
                        // Fix: Reset enable after increment
                        ena[1] <= 1'b0;
                    end
                end else begin
                    digit[1] <= digit[1] + 4'd1;
                    // Fix: Reset enable after increment
                    ena[0] <= 1'b0;
                end
            end else begin
                digit[0] <= digit[0] + 4'd1;
            end
        end
    end

    // Implementation Step 6: Output Assignment
    always @* begin
        q[3:0]   = digit[0];
        q[7:4]   = digit[1];
        q[11:8]  = digit[2];
        q[15:12] = digit[3];
    end

endmodule