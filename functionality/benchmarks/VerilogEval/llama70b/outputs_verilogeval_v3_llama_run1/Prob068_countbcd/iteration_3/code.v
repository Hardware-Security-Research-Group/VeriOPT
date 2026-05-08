module TopModule(
    input clk,
    input reset,
    output [2:0] ena,
    output [15:0] q
);

// Step 1: Define the internal signals and registers
reg [3:0] ones; // ones digit
reg [3:0] tens; // tens digit
reg [3:0] hundreds; // hundreds digit
reg [3:0] thousands; // thousands digit
reg [2:0] ena_int; // internal enable signals
reg [2:0] ena_next; // next enable signals

// Step 2: Implement the BCD counter logic
always @(posedge clk) begin
    if (reset) begin
        // Reset the BCD counter to 0
        // Fix: Added reset logic for all digits
        ones <= 4'd0; // reset ones digit to 0
        tens <= 4'd0; // reset tens digit to 0
        hundreds <= 4'd0; // reset hundreds digit to 0
        thousands <= 4'd0; // reset thousands digit to 0
        ena_int <= 3'b000; // reset enable signals to 0
    end else begin
        // Step 3: Increment the ones digit
        if (ones == 4'd9) begin
            // Fix: Corrected the logic for incrementing the tens digit
            ones <= 4'd0; // reset ones digit to 0
            if (tens == 4'd9) begin
                tens <= 4'd0; // reset tens digit to 0
                if (hundreds == 4'd9) begin
                    hundreds <= 4'd0; // reset hundreds digit to 0
                    // Fix: Added check for thousands digit overflow
                    if (thousands == 4'd9) begin
                        thousands <= 4'd0; // reset thousands digit to 0
                    end else begin
                        thousands <= thousands + 1; // increment thousands digit
                    end
                end else begin
                    hundreds <= hundreds + 1; // increment hundreds digit
                end
            end else begin
                tens <= tens + 1; // increment tens digit
            end
        end else begin
            ones <= ones + 1; // increment ones digit
        end
    end
end

// Step 4: Implement the enable signals
always @(posedge clk) begin
    if (reset) begin
        // Reset the enable signals to 0
        // Fix: Added reset logic for enable signals
        ena_int <= 3'b000; // reset enable signals to 0
    end else begin
        // Step 5: Set the enable signals based on the BCD counter
        // Fix: Changed the condition to check if the ones digit is about to be incremented
        if (ones == 4'd8) begin
            if (tens == 4'd9) begin
                if (hundreds == 4'd9) begin
                    // Fix: Set the enable signal for the thousands digit
                    ena_next[2] = 1'b1;
                    ena_next[1] = 1'b0;
                    ena_next[0] = 1'b0;
                end else begin
                    // Fix: Set the enable signal for the hundreds digit
                    ena_next[2] = 1'b0;
                    ena_next[1] = 1'b1;
                    ena_next[0] = 1'b0;
                end
            end else begin
                // Fix: Set the enable signal for the tens digit
                ena_next[2] = 1'b0;
                ena_next[1] = 1'b0;
                ena_next[0] = 1'b1;
            end
        end else begin
            // Fix: Reset the enable signals to 0
            ena_next[2] = 1'b0;
            ena_next[1] = 1'b0;
            ena_next[0] = 1'b0;
        end
        // Update the enable signals
        // Fix: Added a comment to explain the purpose of this line
        // This line updates the enable signals based on the next state
        ena_int <= ena_next;
    end
end

// Step 6: Assign the output signals
// Fix: Added a comment to explain the purpose of this line
// This line assigns the internal enable signals to the output port
assign ena = ena_int; // assign internal enable signals to output port
// Fix: Added a comment to explain the purpose of this line
// This line assigns the BCD digits to the output port
assign q = {thousands, hundreds, tens, ones}; // assign BCD digits to output port

endmodule