// Step 1: Define the module interface and parameters
module TopModule(
    input  clk,
    input  reset,
    output reg [2:0] ena,
    output reg [15:0] q
);

// Step 2: Implement the BCD counter logic
reg [3:0] ones;
reg [3:0] tens;
reg [3:0] hundreds;
reg [3:0] thousands;

// Initialize the counter values
always @(posedge clk) begin
    // FIX: Changed the sensitivity list to posedge clk to ensure synchronous reset
    if (reset) begin
        // Step 4: Implement the synchronous reset logic
        ones <= 4'd0; // Reset ones to 0
        tens <= 4'd0; // Reset tens to 0
        hundreds <= 4'd0; // Reset hundreds to 0
        thousands <= 4'd0; // Reset thousands to 0
        ena <= 3'd0; // Reset ena to 0
    end else begin
        // Step 2: Implement the BCD counter logic
        if (ones == 4'd9) begin
            ones <= 4'd0;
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

// Step 3: Implement the enable signal logic
always @(posedge clk) begin
    // FIX: Added a separate always block for ena to ensure correct timing
    // Enable signals for tens, hundreds, and thousands digits
    ena[0] = (ones == 4'd9) ? 1'b1 : 1'b0;
    ena[1] = (tens == 4'd9 && ones == 4'd9) ? 1'b1 : 1'b0;
    ena[2] = (hundreds == 4'd9 && tens == 4'd9 && ones == 4'd9) ? 1'b1 : 1'b0;
end

// Step 6: Assign the output signals
always @(posedge clk) begin
    // FIX: Added a separate always block for q to ensure correct timing
    q[3:0] = ones;
    q[7:4] = tens;
    q[11:8] = hundreds;
    q[15:12] = thousands;
end

endmodule