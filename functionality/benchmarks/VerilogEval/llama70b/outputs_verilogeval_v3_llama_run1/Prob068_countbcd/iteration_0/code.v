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

// Step 2: Implement the BCD counter logic
always @(posedge clk) begin
    // Step 3: Implement the reset logic
    if (reset) begin
        ones <= 4'd0; // reset ones digit to 0
        tens <= 4'd0; // reset tens digit to 0
        hundreds <= 4'd0; // reset hundreds digit to 0
        thousands <= 4'd0; // reset thousands digit to 0
    end else begin
        // Step 4: Increment the ones digit
        if (ones == 4'd9) begin
            ones <= 4'd0; // reset ones digit to 0
            if (tens == 4'd9) begin
                tens <= 4'd0; // reset tens digit to 0
                if (hundreds == 4'd9) begin
                    hundreds <= 4'd0; // reset hundreds digit to 0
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

// Step 5: Implement the enable signals
always @(posedge clk) begin
    if (ones == 4'd9) begin
        ena_int[0] <= 1'b1; // set enable signal for tens digit
    end else begin
        ena_int[0] <= 1'b0; // reset enable signal for tens digit
    end
    if (tens == 4'd9) begin
        ena_int[1] <= 1'b1; // set enable signal for hundreds digit
    end else begin
        ena_int[1] <= 1'b0; // reset enable signal for hundreds digit
    end
    if (hundreds == 4'd9) begin
        ena_int[2] <= 1'b1; // set enable signal for thousands digit
    end else begin
        ena_int[2] <= 1'b0; // reset enable signal for thousands digit
    end
end

// Step 6: Assign the output signals
assign ena = ena_int; // assign internal enable signals to output port
assign q = {thousands, hundreds, tens, ones}; // assign BCD digits to output port

endmodule