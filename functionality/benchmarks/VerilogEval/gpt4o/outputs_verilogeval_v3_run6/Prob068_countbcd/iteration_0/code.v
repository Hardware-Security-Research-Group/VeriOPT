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
                // Enable tens digit increment
                if (digit[1] == 4'd9) begin
                    digit[1] <= 4'd0;
                    // Enable hundreds digit increment
                    if (digit[2] == 4'd9) begin
                        digit[2] <= 4'd0;
                        // Enable thousands digit increment
                        if (digit[3] == 4'd9) begin
                            digit[3] <= 4'd0;
                        end else begin
                            digit[3] <= digit[3] + 4'd1;
                        end
                    end else begin
                        digit[2] <= digit[2] + 4'd1;
                    end
                end else begin
                    digit[1] <= digit[1] + 4'd1;
                end
            end else begin
                digit[0] <= digit[0] + 4'd1;
            end
            
            // Update enable signals based on overflow
            ena[0] <= (digit[0] == 4'd9);
            ena[1] <= (digit[1] == 4'd9);
            ena[2] <= (digit[2] == 4'd9);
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