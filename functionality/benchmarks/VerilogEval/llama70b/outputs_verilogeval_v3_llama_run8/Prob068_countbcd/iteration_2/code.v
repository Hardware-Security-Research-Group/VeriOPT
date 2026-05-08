module TopModule(
    input  clk,
    input  reset,
    output reg [2:0] ena, // Fix: Changed output width to 3 bits
    output reg [15:0] q
);

// Step 1: Define the internal signals and variables
reg [3:0] q_ones;  // ones digit
reg [3:0] q_tens;  // tens digit
reg [3:0] q_hundreds;  // hundreds digit
reg [3:0] q_thousands;  // thousands digit

// Step 2: Initialize the internal signals and variables
initial begin
    q_ones = 4'd0;  // initialize ones digit to 0
    q_tens = 4'd0;  // initialize tens digit to 0
    q_hundreds = 4'd0;  // initialize hundreds digit to 0
    q_thousands = 4'd0;  // initialize thousands digit to 0
end

// Step 3: Implement the BCD counter logic
always @(posedge clk or posedge reset) begin
    if (reset) begin  // Step 5: Implement the synchronous reset
        q_ones <= 4'd0;  // reset ones digit to 0
        q_tens <= 4'd0;  // reset tens digit to 0
        q_hundreds <= 4'd0;  // reset hundreds digit to 0
        q_thousands <= 4'd0;  // reset thousands digit to 0
        ena <= 3'b000;  // Fix: Reset ena signal
    end else begin
        if (q_ones == 4'd9) begin  // carry over to tens digit
            q_ones <= 4'd0;
            if (q_tens == 4'd9) begin  // carry over to hundreds digit
                q_tens <= 4'd0;
                if (q_hundreds == 4'd9) begin  // carry over to thousands digit
                    q_hundreds <= 4'd0;
                    if (q_thousands == 4'd9) begin  // overflow, wrap around
                        q_thousands <= 4'd0;
                    end else begin
                        q_thousands <= q_thousands + 1'd1;  // increment thousands digit
                    end
                end else begin
                    q_hundreds <= q_hundreds + 1'd1;  // increment hundreds digit
                end
            end else begin
                q_tens <= q_tens + 1'd1;  // increment tens digit
            end
        end else begin
            q_ones <= q_ones + 1'd1;  // increment ones digit
        end
    end
end

// Step 4: Implement the enable signals for the upper digits
always @(*) begin
    if (q_ones == 4'd9) begin
        ena[0] = 1'b1;  // enable tens digit // Fix: Changed index to 0
    end else begin
        ena[0] = 1'b0;
    end
    if (q_tens == 4'd9 && q_ones == 4'd9) begin
        ena[1] = 1'b1;  // enable hundreds digit // Fix: Changed index to 1
    end else begin
        ena[1] = 1'b0;
    end
    if (q_hundreds == 4'd9 && q_tens == 4'd9 && q_ones == 4'd9) begin
        ena[2] = 1'b1;  // enable thousands digit // Fix: Changed index to 2
    end else begin
        ena[2] = 1'b0;
    end
end

// Step 6: Assign the output signals
assign q[3:0] = q_ones;  // assign ones digit to output
assign q[7:4] = q_tens;  // assign tens digit to output
assign q[11:8] = q_hundreds;  // assign hundreds digit to output
assign q[15:12] = q_thousands;  // assign thousands digit to output

endmodule