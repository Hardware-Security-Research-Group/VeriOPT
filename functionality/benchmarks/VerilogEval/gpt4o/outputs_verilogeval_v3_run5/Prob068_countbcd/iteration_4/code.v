module TopModule (
    input clk,
    input reset,
    output reg [2:0] ena,
    output reg [15:0] q
);

    // Registers for each BCD digit
    reg [3:0] ones;
    reg [3:0] tens;
    reg [3:0] hundreds;
    reg [3:0] thousands;
    
    // Synchronous logic triggered on the positive edge of the clock
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Reset all BCD digits and enable signals to 0
            ones <= 4'd0;
            tens <= 4'd0;
            hundreds <= 4'd0;
            thousands <= 4'd0;
            ena <= 3'b000;
        end else begin
            // Increment logic for the ones digit
            if (ones == 4'd9) begin
                ones <= 4'd0;
                ena[0] <= 1'b1; // Enable tens digit increment
            end else begin
                ones <= ones + 1'b1;
                ena[0] <= 1'b0;
            end

            // Increment logic for the tens digit
            if (ena[0]) begin
                if (tens == 4'd9) begin
                    tens <= 4'd0;
                    ena[1] <= 1'b1; // Enable hundreds digit increment
                end else begin
                    tens <= tens + 1'b1;
                    ena[1] <= 1'b0;
                end
            end else begin
                ena[1] <= 1'b0;
            end

            // Increment logic for the hundreds digit
            if (ena[1]) begin
                if (hundreds == 4'd9) begin
                    hundreds <= 4'd0;
                    ena[2] <= 1'b1; // Enable thousands digit increment
                end else begin
                    hundreds <= hundreds + 1'b1;
                    ena[2] <= 1'b0;
                end
            end else begin
                ena[2] <= 1'b0;
            end

            // Increment logic for the thousands digit
            if (ena[2]) begin
                if (thousands == 4'd9) begin
                    thousands <= 4'd0;
                end else begin
                    thousands <= thousands + 1'b1;
                end
            end
        end
    end

    // Combine BCD digits into a 16-bit output
    always @* begin
        q = {thousands, hundreds, tens, ones};
    end

endmodule