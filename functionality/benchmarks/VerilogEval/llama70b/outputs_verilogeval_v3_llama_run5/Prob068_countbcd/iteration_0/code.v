// Step 1: Define the module interface and parameters
module TopModule(
    input clk,
    input reset,
    output [2:0] ena,
    output [15:0] q
);

// Step 2: Initialize the counter and enable signals
reg [3:0] ones; // ones digit
reg [3:0] tens;  // tens digit
reg [3:0] hundreds; // hundreds digit
reg [3:0] thousands; // thousands digit
reg [2:0] ena_reg; // enable signals

// Step 3: Implement the BCD counter logic
always @(posedge clk or posedge reset) begin
    // Step 3a: Initialize the counter on reset
    if (reset) begin
        ones <= 4'd0;
        tens <= 4'd0;
        hundreds <= 4'd0;
        thousands <= 4'd0;
    end else begin
        // Step 3b: Increment the ones digit
        if (ones == 4'd9) begin
            ones <= 4'd0;
            // Step 3c: Propagate the carry to the next digit
            if (tens == 4'd9) begin
                tens <= 4'd0;
                if (hundreds == 4'd9) begin
                    hundreds <= 4'd0;
                    if (thousands == 4'd9) begin
                        thousands <= 4'd0;
                    end else begin
                        thousands <= thousands + 1;
                    end
                end else begin
                    hundreds <= hundreds + 1;
                end
            end else begin
                tens <= tens + 1;
            end
        end else begin
            ones <= ones + 1;
        end
    end
end

// Step 4: Generate the enable signals
always @(posedge clk or posedge reset) begin
    // Step 4a: Initialize the enable signals on reset
    if (reset) begin
        ena_reg <= 3'd0;
    end else begin
        // Step 4b: Generate the enable signals for each digit
        if (ones == 4'd8) begin
            ena_reg[0] <= 1'b1; // enable tens digit
        end else begin
            ena_reg[0] <= 1'b0;
        end
        if (tens == 4'd8) begin
            ena_reg[1] <= 1'b1; // enable hundreds digit
        end else begin
            ena_reg[1] <= 1'b0;
        end
        if (hundreds == 4'd8) begin
            ena_reg[2] <= 1'b1; // enable thousands digit
        end else begin
            ena_reg[2] <= 1'b0;
        end
    end
end

// Step 5: Implement the synchronous reset
// Already implemented in Step 3

// Step 6: Assign the output signals
assign q[3:0] = ones;
assign q[7:4] = tens;
assign q[11:8] = hundreds;
assign q[15:12] = thousands;
assign ena = ena_reg;

endmodule