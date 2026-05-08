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
reg [WIDTH-1:0] next_ones, next_tens, next_hundreds, next_thousands; // Next values for each BCD digit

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
        ones <= next_ones;
        tens <= next_tens;
        hundreds <= next_hundreds;
        thousands <= next_thousands;
    end
end

// Step 5: Implement the Next State Logic
// Fix: Correctly calculate the next state for each digit
always @(*) begin
    // Fix: Initialize next states with current states
    next_ones = ones + 1'd1;
    next_tens = tens;
    next_hundreds = hundreds;
    next_thousands = thousands;
    
    // Fix: Correctly handle the carry-over logic for each digit
    if (ones == 4'd9) begin
        next_ones = 4'd0;
        next_tens = tens + 1'd1;
    end
    
    if (tens == 4'd9 && ones == 4'd0) begin
        next_tens = 4'd0;
        next_hundreds = hundreds + 1'd1;
    end
    
    if (hundreds == 4'd9 && tens == 4'd0 && ones == 4'd0) begin
        next_hundreds = 4'd0;
        next_thousands = thousands + 1'd1;
    end
    
    // Fix: Correctly implement the enable signal logic
    if (ones == 4'd9) begin
        ena[0] = 1'b1;
    end else begin
        ena[0] = 1'b0;
    end
    
    if (tens == 4'd9 && ones == 4'd0) begin
        ena[1] = 1'b1;
    end else begin
        ena[1] = 1'b0;
    end
    
    if (hundreds == 4'd9 && tens == 4'd0 && ones == 4'd0) begin
        ena[2] = 1'b1;
    end else begin
        ena[2] = 1'b0;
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