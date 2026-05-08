module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

    // Step 2: Initialization and Reset Logic
    always @(posedge clk) begin
        if (reset) begin
            // Reset the clock to 12:00 AM
            hh <= 8'h12; // BCD for 12
            mm <= 8'h00; // BCD for 00
            ss <= 8'h00; // BCD for 00
            pm <= 1'b0;  // AM
        end else if (ena) begin
            // Step 3: Enable Logic
            // Increment seconds
            if (ss == 8'h59) begin
                ss <= 8'h00; // Reset seconds

                // Step 5: Minute Overflow Logic
                // Increment minutes
                if (mm == 8'h59) begin
                    mm <= 8'h00; // Reset minutes

                    // Step 6: Hour Overflow Logic
                    // Increment hours
                    if (hh == 8'h12) begin
                        hh <= 8'h01; // Reset hours
                        pm <= ~pm;   // Toggle AM/PM
                    end else begin
                        hh <= hh + 1; // Increment hours
                    end
                end else begin
                    mm <= mm + 1; // Increment minutes
                end
            end else begin
                ss <= ss + 1; // Increment seconds
            end
        end
    end

    // Step 7: BCD Handling
    // No additional logic needed since counters are managed in BCD format

    // Step 8: Output Assignment
    // Outputs are directly assigned from registers

endmodule