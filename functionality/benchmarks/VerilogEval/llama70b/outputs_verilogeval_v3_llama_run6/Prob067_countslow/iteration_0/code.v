module TopModule(
    input  clk,
    input  reset,
    input  slowena,
    output [3:0] q
);

// Step 2: Define the internal signals and registers
reg [3:0] count; // 4-bit register to store the count value

// Step 3: Implement the reset logic
always @(posedge clk) begin
    // Step 3: On the positive edge of the clock, check if the reset input is high
    if (reset) begin
        // If reset is high, reset the count value to 0
        count <= 4'd0;
    end
    // Step 4: Implement the counting logic
    else if (slowena) begin
        // If slowena is high, increment the count value by 1
        if (count == 4'd9) begin
            // If the count value reaches 9, reset it to 0
            count <= 4'd0;
        end
        else begin
            count <= count + 4'd1;
        end
    end
end

// Step 5: Assign the count value to the output port q
assign q = count;

endmodule