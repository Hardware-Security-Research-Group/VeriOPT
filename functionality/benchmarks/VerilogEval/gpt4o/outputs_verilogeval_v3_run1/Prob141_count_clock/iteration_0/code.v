module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

    // Step 1: Define parameters for maximum values
    parameter MAX_HOURS = 8'b00010010; // BCD for 12
    parameter MAX_MINUTES = 8'b01011001; // BCD for 59
    parameter MAX_SECONDS = 8'b01011001; // BCD for 59
    parameter MIN_HOURS = 8'b00000001; // BCD for 1

    // Step 2: Implement synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            // Reset clock to "12:00:00 AM"
            hh <= 8'b00010010; // BCD for 12
            mm <= 8'b00000000; // BCD for 00
            ss <= 8'b00000000; // BCD for 00
            pm <= 1'b0; // AM
        end else if (ena) begin
            // Step 3: Increment Seconds
            if (ss < MAX_SECONDS) begin
                ss <= ss + 1;
            end else begin
                ss <= 8'b00000000; // Reset seconds to 00
                // Step 4: Increment Minutes
                if (mm < MAX_MINUTES) begin
                    mm <= mm + 1;
                end else begin
                    mm <= 8'b00000000; // Reset minutes to 00
                    // Step 5: Increment Hours
                    if (hh < MAX_HOURS) begin
                        hh <= hh + 1;
                    end else begin
                        hh <= MIN_HOURS; // Reset hours to 01
                        // Step 6: Toggle AM/PM
                        pm <= ~pm;
                    end
                end
            end
        end
    end
endmodule