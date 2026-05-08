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
always @(posedge clk or posedge reset) begin
    if (reset) begin // Reset condition
        // Reset all BCD digits and enable signals to their initial values (0)
        ones <= 4'd0;
        tens <= 4'd0;
        hundreds <= 4'd0;
        thousands <= 4'd0;
        ena <= 3'b000; // Reset enable signals
    end else begin
        // Step 4: Implement the Increment Logic for Each Digit
        // Calculate next values for each digit
        next_ones = ones + 1'd1;
        if (ones == 4'd9) begin
            next_ones = 4'd0;
        end
        
        // Only increment tens, hundreds, and thousands when the previous digit needs to roll over
        if (ones == 4'd9) begin
            next_tens = tens + 1'd1;
            if (tens == 4'd9) begin
                next_tens = 4'd0;
            end
        end else begin
            next_tens = tens;
        end
        
        if (tens == 4'd9 && ones == 4'd0) begin
            next_hundreds = hundreds + 1'd1;
            if (hundreds == 4'd9) begin
                next_hundreds = 4'd0;
            end
        end else begin
            next_hundreds = hundreds;
        end
        
        if (hundreds == 4'd9 && tens == 4'd0 && ones == 4'd0) begin
            next_thousands = thousands + 1'd1;
            if (thousands == 4'd9) begin
                next_thousands = 4'd0;
            end
        end else begin
            next_thousands = thousands;
        end
        
        // Update BCD digits
        ones <= next_ones;
        tens <= next_tens;
        hundreds <= next_hundreds;
        thousands <= next_thousands;
        
        // Step 5: Implement the Enable Signal Logic
        // Enable signals are high when the previous digit needs to roll over
        ena[0] = (ones == 4'd9) ? 1'b1 : 1'b0; // Enable signal for tens digit
        ena[1] = (tens == 4'd9 && ones == 4'd9) ? 1'b1 : 1'b0; // Enable signal for hundreds digit
        ena[2] = (hundreds == 4'd9 && tens == 4'd9 && ones == 4'd9) ? 1'b1 : 1'b0; // Enable signal for thousands digit
    end
end

// Step 6: Assign Outputs
assign q[3:0] = ones; // Ones digit
assign q[7:4] = tens; // Tens digit
assign q[11:8] = hundreds; // Hundreds digit
assign q[15:12] = thousands; // Thousands digit

// Step 7 & 8: Finalize the Module
// All necessary steps have been implemented above

endmodule