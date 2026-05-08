module TopModule (
    input clk,            // Clock signal
    input reset,          // Synchronous active-high reset
    output reg [2:0] ena, // Enable signals for the upper three digits
    output reg [15:0] q   // 16-bit BCD output
);

    // Declare internal registers for BCD digits
    reg [3:0] ones, tens, hundreds, thousands;

    // Always block triggered on the positive edge of the clock
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Ensure reset logic initializes all BCD digits and enable signals to 0
            ones <= 4'd0;
            tens <= 4'd0;
            hundreds <= 4'd0;
            thousands <= 4'd0;
            ena <= 3'b000; // Reset enable signals
        end else begin
            // Increment logic for ones digit
            if (ones == 4'd9) begin
                ones <= 4'd0;
                ena[0] <= 1'b1; // Set enable for tens digit
            end else begin
                ones <= ones + 1'b1;
                ena[0] <= 1'b0; // Fix: Ensure ena[0] is reset if no carry
            end

            // Increment logic for tens digit if there is a carry from ones
            if (ena[0]) begin
                if (tens == 4'd9) begin
                    tens <= 4'd0;
                    ena[1] <= 1'b1; // Set enable for hundreds digit
                end else begin
                    tens <= tens + 1'b1;
                    ena[1] <= 1'b0; // Fix: Ensure ena[1] is reset if no carry
                end
            end

            // Increment logic for hundreds digit if there is a carry from tens
            if (ena[1]) begin
                if (hundreds == 4'd9) begin
                    hundreds <= 4'd0;
                    ena[2] <= 1'b1; // Set enable for thousands digit
                end else begin
                    hundreds <= hundreds + 1'b1;
                    ena[2] <= 1'b0; // Fix: Ensure ena[2] is reset if no carry
                end
            end

            // Increment logic for thousands digit if there is a carry from hundreds
            if (ena[2]) begin
                if (thousands == 4'd9) begin
                    thousands <= 4'd0;
                end else begin
                    thousands <= thousands + 1'b1;
                end
            end
        end

        // Fix: Concatenate BCD digits for output
        q <= {thousands, hundreds, tens, ones};
    end

endmodule