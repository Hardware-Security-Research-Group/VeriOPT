module TopModule(
    input  clk,
    input  reset,
    output reg [2:0] ena, // Enable signals for tens, hundreds, and thousands digits
    output reg [15:0] q   // 4-digit BCD counter output
);

// Step 1: Define the Module Interface
// Already done in the module declaration above

// Step 2: Initialize Variables and Parameters
parameter WIDTH = 4; // Width of each BCD digit
reg [WIDTH-1:0] ones, tens, hundreds, thousands; // Registers for each BCD digit

// Step 3: Implement the Reset Logic
// Fix: Ensure the reset is handled synchronously
always @(posedge clk) begin
    // Fix: Reset all BCD digits and enable signals to their initial values (0) on reset
    if (reset) begin
        ones <= 4'd0;
        tens <= 4'd0;
        hundreds <= 4'd0;
        thousands <= 4'd0;
        ena <= 3'b000; // Reset enable signals
    end else begin
        // Step 4: Implement the Increment Logic for Each Digit
        // Fix: Correctly implement the counting logic for each digit
        // Fix: Handle the carry-over logic for each digit
        if (ones == 4'd9) begin
            // Fix: If ones digit is 9, reset it to 0 and increment the tens digit
            ones <= 4'd0;
            if (tens == 4'd9) begin
                // Fix: If tens digit is 9, reset it to 0 and increment the hundreds digit
                tens <= 4'd0;
                if (hundreds == 4'd9) begin
                    // Fix: If hundreds digit is 9, reset it to 0 and increment the thousands digit
                    hundreds <= 4'd0;
                    if (thousands == 4'd9) begin
                        // Fix: If thousands digit is 9, reset it to 0 (no further increment)
                        thousands <= 4'd0;
                    end else begin
                        // Fix: Increment the thousands digit
                        thousands <= thousands + 1'd1;
                    end
                end else begin
                    // Fix: Increment the hundreds digit
                    hundreds <= hundreds + 1'd1;
                end
            end else begin
                // Fix: Increment the tens digit
                tens <= tens + 1'd1;
            end
        end else begin
            // Fix: Increment the ones digit
            ones <= ones + 1'd1;
        end
        
        // Step 5: Implement the Enable Signal Logic
        // Fix: Correctly implement the enable signal logic
        if (ones == 4'd9) begin
            // Fix: If ones digit is 9, set the enable signal for the tens digit high
            ena[0] = 1'b1;
        end else begin
            // Fix: Otherwise, set the enable signal for the tens digit low
            ena[0] = 1'b0;
        end
        
        if (tens == 4'd9 && ones == 4'd0) begin
            // Fix: If tens digit is 9 and ones digit is 0, set the enable signal for the hundreds digit high
            ena[1] = 1'b1;
        end else begin
            // Fix: Otherwise, set the enable signal for the hundreds digit low
            ena[1] = 1'b0;
        end
        
        if (hundreds == 4'd9 && tens == 4'd0 && ones == 4'd0) begin
            // Fix: If hundreds digit is 9, tens digit is 0, and ones digit is 0, set the enable signal for the thousands digit high
            ena = 1'b1;
        end else begin
            // Fix: Otherwise, set the enable signal for the thousands digit low
            ena = 1'b0;
        end
    end
end

// Step 6: Assign Outputs
// Fix: Correctly assign the output signals
assign q[3:0] = ones; // Ones digit
assign q[7:4] = tens; // Tens digit
assign q[11:8] = hundreds; // Hundreds digit
assign q[15:12] = thousands; // Thousands digit

// Step 7 & 8: Finalize the Module
// All necessary steps have been implemented above

endmodule