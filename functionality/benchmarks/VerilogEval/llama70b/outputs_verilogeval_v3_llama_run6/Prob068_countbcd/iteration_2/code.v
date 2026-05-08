// Step 1: Define the module and its ports
// Fix: Change the width of the ena output to 3 bits
module TopModule(
    input clk,
    input reset,
    output [3:1] ena, // Changed from [2:0] to [3:1]
    output [15:0] q
);

// Step 2: Determine the internal signals and registers
reg [3:0] ones; // ones digit counter
reg [3:0] tens; // tens digit counter
reg [3:0] hundreds; // hundreds digit counter
reg [3:0] thousands; // thousands digit counter
reg [3:1] ena_reg; // internal enable signals, changed from [2:0] to [3:1]

// Step 3: Implement the BCD counter logic
// Fix: Update the reset logic to be sensitive to the positive edge of the clock and reset
always @(posedge clk or posedge reset) begin // Added posedge reset to the sensitivity list
    if (reset) begin
        // Fix: Reset all counters and enable signals
        ones <= 4'd0; // Reset ones digit counter
        tens <= 4'd0; // Reset tens digit counter
        hundreds <= 4'd0; // Reset hundreds digit counter
        thousands <= 4'd0; // Reset thousands digit counter
        ena_reg <= 3'b000; // Reset enable signals, changed from 3'd0 to 3'b000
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

        // Fix: Update the enable signal generation
        // Enable signal generation for tens digit
        if (ones == 4'd9) begin
            ena_reg[1] <= 1'd1; // Set enable signal for tens digit
        end else begin
            ena_reg[1] <= 1'd0; // Clear enable signal for tens digit
        end

        // Enable signal generation for hundreds digit
        if (tens == 4'd9 && ones == 4'd0) begin
            ena_reg[2] <= 1'd1; // Set enable signal for hundreds digit
        end else begin
            ena_reg[2] <= 1'd0; // Clear enable signal for hundreds digit
        end

        // Enable signal generation for thousands digit
        if (hundreds == 4'd9 && tens == 4'd0 && ones == 4'd0) begin
            ena_reg[3] <= 1'd1; // Set enable signal for thousands digit
        end else begin
            ena_reg[3] <= 1'd0; // Clear enable signal for thousands digit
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