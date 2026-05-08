// Step 1: Define the module and its ports
module TopModule(
    input clk,
    input reset,
    output [2:0] ena,
    output [15:0] q
);

// Step 2: Determine the internal signals and registers
reg [3:0] ones; // ones digit counter
reg [3:0] tens; // tens digit counter
reg [3:0] hundreds; // hundreds digit counter
reg [3:0] thousands; // thousands digit counter
reg [2:0] ena_reg; // internal enable signals

// Step 3: Implement the BCD counter logic
// Fix: Update the reset logic to be sensitive to the positive edge of the clock
always @(posedge clk) begin
    // Fix: Update the reset logic to reset all counters and enable signals
    if (reset) begin // Step 5: Implement the synchronous reset
        ones <= 4'd0; // Reset ones digit counter
        tens <= 4'd0; // Reset tens digit counter
        hundreds <= 4'd0; // Reset hundreds digit counter
        thousands <= 4'd0; // Reset thousands digit counter
        ena_reg <= 3'd0; // Reset enable signals
    end else begin
        // Implement the ones digit counter
        if (ones == 4'd9) begin
            ones <= 4'd0; // Reset ones digit counter when it overflows
            // Implement the tens digit counter
            if (tens == 4'd9) begin
                tens <= 4'd0; // Reset tens digit counter when it overflows
                // Implement the hundreds digit counter
                if (hundreds == 4'd9) begin
                    hundreds <= 4'd0; // Reset hundreds digit counter when it overflows
                    thousands <= thousands + 1'd1; // Increment thousands digit counter
                end else begin
                    hundreds <= hundreds + 1'd1; // Increment hundreds digit counter
                end
            end else begin
                tens <= tens + 1'd1; // Increment tens digit counter
            end
        end else begin
            ones <= ones + 1'd1; // Increment ones digit counter
        end

        // Fix: Update the enable signal generation to be synchronous with the clock
        // Enable signal generation for tens digit
        if (ones == 4'd9) begin
            ena_reg[0] <= 1'd1; // Set enable signal for tens digit
        end else begin
            ena_reg[0] <= 1'd0; // Clear enable signal for tens digit
        end

        // Enable signal generation for hundreds digit
        if (tens == 4'd9 && ones == 4'd0) begin
            ena_reg[1] <= 1'd1; // Set enable signal for hundreds digit
        end else begin
            ena_reg[1] <= 1'd0; // Clear enable signal for hundreds digit
        end

        // Enable signal generation for thousands digit
        if (hundreds == 4'd9 && tens == 4'd0 && ones == 4'd0) begin
            ena_reg[2] <= 1'd1; // Set enable signal for thousands digit
        end else begin
            ena_reg[2] <= 1'd0; // Clear enable signal for thousands digit
        end
    end
end

// Step 6: Assign the output ports
assign ena = ena_reg; // Assign internal enable signals to output
assign q[3:0] = ones; // Assign ones digit to output
assign q[7:4] = tens; // Assign tens digit to output
assign q[11:8] = hundreds; // Assign hundreds digit to output
assign q[15:12] = thousands; // Assign thousands digit to output

endmodule