module TopModule (
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

    always @(posedge clk) begin
        if (reset) begin
            // Fix: Ensure reset sets clock to 12:00:00 AM
            hh <= 8'b00010010;  // 12 in BCD
            mm <= 8'b00000000;  // 00 in BCD
            ss <= 8'b00000000;  // 00 in BCD
            pm <= 1'b0;         // AM
        end else if (ena) begin
            // Fix: Correct seconds counter logic
            if (ss == 8'b01011001) begin  // 59 in BCD
                ss <= 8'b00000000;        // Reset seconds to 00
                // Fix: Correct minutes counter logic
                if (mm == 8'b01011001) begin  // 59 in BCD
                    mm <= 8'b00000000;        // Reset minutes to 00
                    // Fix: Correct hours counter logic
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

endmodule