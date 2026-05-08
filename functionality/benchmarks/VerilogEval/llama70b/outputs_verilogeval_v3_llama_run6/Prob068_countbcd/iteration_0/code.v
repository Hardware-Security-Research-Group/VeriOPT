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
// Step 3a: Implement the ones digit counter
always @(posedge clk or posedge reset) begin
    if (reset) begin // Step 5: Implement the synchronous reset
        ones <= 4'd0;
    end else begin
        if (ones == 4'd9) begin // ones digit overflow
            ones <= 4'd0;
        end else begin
            ones <= ones + 1'd1;
        end
    end
end

// Step 3b: Implement the tens digit counter
always @(posedge clk or posedge reset) begin
    if (reset) begin // Step 5: Implement the synchronous reset
        tens <= 4'd0;
    end else if (ones == 4'd0 && ena_reg[0]) begin // conditional increment
        if (tens == 4'd9) begin // tens digit overflow
            tens <= 4'd0;
        end else begin
            tens <= tens + 1'd1;
        end
    end else begin
        tens <= tens;
    end
end

// Step 3c: Implement the hundreds digit counter
always @(posedge clk or posedge reset) begin
    if (reset) begin // Step 5: Implement the synchronous reset
        hundreds <= 4'd0;
    end else if (tens == 4'd0 && ena_reg[1]) begin // conditional increment
        if (hundreds == 4'd9) begin // hundreds digit overflow
            hundreds <= 4'd0;
        end else begin
            hundreds <= hundreds + 1'd1;
        end
    end else begin
        hundreds <= hundreds;
    end
end

// Step 3d: Implement the thousands digit counter
always @(posedge clk or posedge reset) begin
    if (reset) begin // Step 5: Implement the synchronous reset
        thousands <= 4'd0;
    end else if (hundreds == 4'd0 && ena_reg[2]) begin // conditional increment
        if (thousands == 4'd9) begin // thousands digit overflow
            thousands <= 4'd0;
        end else begin
            thousands <= thousands + 1'd1;
        end
    end else begin
        thousands <= thousands;
    end
end

// Step 4: Implement the enable signals
// Step 4a: Implement the enable signal for the tens digit
always @(posedge clk) begin
    if (ones == 4'd9) begin
        ena_reg[0] <= 1'd1;
    end else begin
        ena_reg[0] <= 1'd0;
    end
end

// Step 4b: Implement the enable signal for the hundreds digit
always @(posedge clk) begin
    if (tens == 4'd9 && ones == 4'd0) begin
        ena_reg[1] <= 1'd1;
    end else begin
        ena_reg[1] <= 1'd0;
    end
end

// Step 4c: Implement the enable signal for the thousands digit
always @(posedge clk) begin
    if (hundreds == 4'd9 && tens == 4'd0 && ones == 4'd0) begin
        ena_reg[2] <= 1'd1;
    end else begin
        ena_reg[2] <= 1'd0;
    end
end

// Step 6: Assign the output ports
assign q[3:0] = ones; // assign ones digit to output
assign q[7:4] = tens; // assign tens digit to output
assign q[11:8] = hundreds; // assign hundreds digit to output
assign q[15:12] = thousands; // assign thousands digit to output
assign ena = ena_reg; // assign internal enable signals to output

endmodule