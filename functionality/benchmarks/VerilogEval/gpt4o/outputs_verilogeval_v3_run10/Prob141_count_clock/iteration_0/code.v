module TopModule (
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

    // Step 2: Reset Logic
    always @(posedge clk) begin
        if (reset) begin
            // Initialize to "12:00 AM"
            hh <= 8'b0001_0010; // BCD for 12
            mm <= 8'b0000_0000; // BCD for 00
            ss <= 8'b0000_0000; // BCD for 00
            pm <= 0;           // AM
        end
        // Step 3: Enable Logic
        else if (ena) begin
            // Step 4: Seconds Counter
            if (ss == 8'b0101_1001) begin // BCD for 59
                ss <= 8'b0000_0000; // Reset to 00
                // Step 5: Minutes Counter
                if (mm == 8'b0101_1001) begin // BCD for 59
                    mm <= 8'b0000_0000; // Reset to 00
                    // Step 6: Hours Counter
                    if (hh == 8'b0001_0010) begin // BCD for 12
                        hh <= 8'b0000_0001; // Reset to 01
                        // Step 7: AM/PM Logic
                        pm <= ~pm; // Toggle AM/PM
                    end else if (hh == 8'b0001_0001) begin // BCD for 11
                        hh <= 8'b0001_0010; // Increment to 12
                    end else begin
                        hh <= hh + 8'b0000_0001; // Increment hours
                    end
                end else begin
                    mm <= mm + 8'b0000_0001; // Increment minutes
                end
            end else begin
                ss <= ss + 8'b0000_0001; // Increment seconds
            end
        end
    end

    // Step 8: Output Assignments (Handled implicitly via always block assignments)

endmodule