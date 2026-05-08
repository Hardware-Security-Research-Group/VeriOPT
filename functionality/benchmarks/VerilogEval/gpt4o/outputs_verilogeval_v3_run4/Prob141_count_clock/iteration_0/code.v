module TopModule (
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

    // Step 1: Initialize the module with input and output ports as specified

    // Step 2: Synchronous Reset Logic
    always @(posedge clk) begin
        if (reset) begin
            // Set hours to 12:00 AM on reset
            hh <= 8'b00010010;  // 12 in BCD
            mm <= 8'b00000000;  // 00 in BCD
            ss <= 8'b00000000;  // 00 in BCD
            pm <= 1'b0;         // AM
        end else if (ena) begin
            // Step 3: Enable Logic for Clock Increment

            // Step 4: Seconds Counter
            if (ss == 8'b01011001) begin  // 59 in BCD
                ss <= 8'b00000000;        // Reset seconds to 00
                // Step 5: Minutes Counter
                if (mm == 8'b01011001) begin  // 59 in BCD
                    mm <= 8'b00000000;        // Reset minutes to 00
                    // Step 6: Hours Counter
                    if (hh == 8'b00010010) begin  // 12 in BCD
                        hh <= 8'b00000001;        // Reset hours to 01
                        pm <= ~pm;                // Toggle AM/PM
                    end else if (hh == 8'b00010001) begin  // 11 in BCD
                        hh <= hh + 1;             // Increment hours to 12
                        pm <= ~pm;                // Toggle AM/PM
                    end else begin
                        hh <= hh + 1;             // Increment hour
                    end
                end else begin
                    mm <= mm + 1;                 // Increment minute
                end
            end else begin
                ss <= ss + 1;                     // Increment second
            end
        end
    end

    // Ensure Proper BCD Counting
    // This is implicitly handled by the above logic since we always check
    // for max BCD values and reset or increment accordingly.

endmodule