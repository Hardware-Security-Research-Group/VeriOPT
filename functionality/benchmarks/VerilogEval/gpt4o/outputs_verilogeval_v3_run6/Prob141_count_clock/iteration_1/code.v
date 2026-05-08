module TopModule (
    input wire clk,       // Clock signal
    input wire reset,     // Active high reset
    input wire ena,       // Enable signal
    output reg pm,        // AM/PM indicator
    output reg [7:0] hh,  // Hours in BCD
    output reg [7:0] mm,  // Minutes in BCD
    output reg [7:0] ss   // Seconds in BCD
);

    // Internal signals for enable propagation
    reg ena_sec;
    reg ena_min;
    reg ena_hour;

    // Step 2: Initialization on Reset
    always @(posedge clk) begin
        if (reset) begin
            // Initialize to 12:00:00 AM
            hh <= 8'b0001_0010; // Fix: BCD for 12
            mm <= 8'b0000_0000; // Fix: BCD for 00
            ss <= 8'b0000_0000; // Fix: BCD for 00
            pm <= 1'b0;         // Fix: AM
        end else if (ena) begin
            // Step 3: Seconds Counter
            if (ss == 8'b0101_1001) begin // Fix: BCD for 59
                ss <= 8'b0000_0000;       // Reset seconds to 00
                ena_min <= 1'b1;          // Enable minutes increment
            end else begin
                ss <= ss + 1'b1;          // Increment seconds
                ena_min <= 1'b0;
            end

            // Step 4: Minutes Counter
            if (ena_min) begin
                if (mm == 8'b0101_1001) begin // Fix: BCD for 59
                    mm <= 8'b0000_0000;       // Reset minutes to 00
                    ena_hour <= 1'b1;         // Enable hours increment
                end else begin
                    mm <= mm + 1'b1;          // Increment minutes
                    ena_hour <= 1'b0;
                end
            end

            // Step 5: Hours Counter
            if (ena_hour) begin
                if (hh == 8'b0001_0010) begin // Fix: BCD for 12
                    hh <= 8'b0000_0001;       // Reset hours to 01
                    pm <= ~pm;                // Toggle AM/PM
                end else if (hh == 8'b0001_0001) begin // Fix: BCD for 11
                    hh <= 8'b0001_0010;       // Increment to 12
                end else begin
                    hh <= hh + 1'b1;          // Increment hours
                end
            end
        end
    end

    // Step 6: Output Assignments are implicit in the always blocks
endmodule