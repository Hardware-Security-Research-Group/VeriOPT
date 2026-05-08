module TopModule(
    input clk,
    input reset,
    output [2:0] ena,
    output [15:0] q
);

// Step 1: Define the module interface and parameters
parameter DIGIT_BITS = 4; // number of bits per digit
reg [DIGIT_BITS-1:0] ones; // ones digit
reg [DIGIT_BITS-1:0] tens; // tens digit
reg [DIGIT_BITS-1:0] hundreds; // hundreds digit
reg [DIGIT_BITS-1:0] thousands; // thousands digit
reg [2:0] ena_reg; // enable signals

// Step 2: Implement the BCD counter logic
// Fix: Use posedge clk sensitivity and check for reset signal
always @(posedge clk) begin
    if (reset) begin
        // Initialize counter values to 0 on reset
        ones <= 0;
        tens <= 0;
        hundreds <= 0;
        thousands <= 0;
        ena_reg <= 0;
    end else begin
        // Increment ones digit by 1
        if (ones == 9) begin
            // If ones digit reaches 9, increment tens digit by 1 and reset ones digit to 0
            ones <= 0;
            if (tens == 9) begin
                // If tens digit reaches 9, increment hundreds digit by 1 and reset tens digit to 0
                tens <= 0;
                if (hundreds == 9) begin
                    // If hundreds digit reaches 9, increment thousands digit by 1 and reset hundreds digit to 0
                    hundreds <= 0;
                    if (thousands == 9) begin
                        // If thousands digit reaches 9, wrap around to 0
                        thousands <= 0;
                    end else begin
                        // Increment thousands digit by 1
                        thousands <= thousands + 1;
                    end
                end else begin
                    // Increment hundreds digit by 1
                    hundreds <= hundreds + 1;
                end
            end else begin
                // Increment tens digit by 1
                tens <= tens + 1;
            end
        end else begin
            // Increment ones digit by 1
            ones <= ones + 1;
        end

        // Fix: Generate enable signals correctly
        // The enable signal for each digit should be high when the previous digit has reached 9
        // and the counter is not being reset
        if (reset) begin
            ena_reg <= 0;
        end else if (ones == 9) begin
            // Enable tens digit increment when ones digit reaches 9
            ena_reg[0] <= 1'b1;
            ena_reg[1] <= 1'b0;
            ena_reg[2] <= 1'b0;
        end else if (tens == 9) begin
            // Enable hundreds digit increment when tens digit reaches 9
            ena_reg[0] <= 1'b0;
            ena_reg[1] <= 1'b1;
            ena_reg[2] <= 1'b0;
        end else if (hundreds == 9) begin
            // Enable thousands digit increment when hundreds digit reaches 9
            ena_reg[0] <= 1'b0;
            ena_reg[1] <= 1'b0;
            ena_reg[2] <= 1'b1;
        end else begin
            // Reset enable signals when none of the above conditions are met
            ena_reg <= 0;
        end
    end
end

// Step 3: Assign the output signals
// Fix: Assign ena_reg to ena
assign ena = ena_reg;
assign q[3:0] = ones; // assign ones digit to q[3:0]
assign q[7:4] = tens; // assign tens digit to q[7:4]
assign q[11:8] = hundreds; // assign hundreds digit to q[11:8]
assign q[15:12] = thousands; // assign thousands digit to q[15:12]

endmodule