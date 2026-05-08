module TopModule (
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

    // Reset Logic - Initialize to "12:00 AM"
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Ensure proper initialization on reset
            hh <= 8'b0001_0010; // BCD for 12
            mm <= 8'b0000_0000; // BCD for 00
            ss <= 8'b0000_0000; // BCD for 00
            pm <= 0;           // AM
        end
        // Enable Logic - Increment when enabled
        else if (ena) begin
            // Fix: BCD Enforcement for Seconds Counter
            if (ss == 8'b0101_1001) begin // BCD for 59
                ss <= 8'b0000_0000; // Reset to 00
                // Fix: BCD Enforcement for Minutes Counter
                if (mm == 8'b0101_1001) begin // BCD for 59
                    mm <= 8'b0000_0000; // Reset to 00
                    // Fix: Hour Transition Logic
                    if (hh == 8'b0001_0010) begin // BCD for 12
                        hh <= 8'b0000_0001; // Reset to 01
                        // Fix: AM/PM Toggle Logic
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

    // Note: Output Assignments are implicitly handled within the always block

endmodule