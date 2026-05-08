module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

    // Always block to handle reset and clock increments
    always @(posedge clk) begin
        // Fix: Ensure reset has the highest priority
        if (reset) begin
            // Reset the clock to 12:00 AM
            hh <= 8'h12; // BCD for 12
            mm <= 8'h00; // BCD for 00
            ss <= 8'h00; // BCD for 00
            pm <= 1'b0;  // AM
        end else if (ena) begin
            // Fix: Increment seconds only when enabled
            if (ss == 8'h59) begin
                ss <= 8'h00; // Reset seconds to 00

                // Fix: Check minute overflow and increment minutes
                if (mm == 8'h59) begin
                    mm <= 8'h00; // Reset minutes to 00

                    // Fix: Check hour overflow and handle AM/PM transition
                    if (hh == 8'h12) begin
                        hh <= 8'h01; // Reset hours to 01
                        pm <= ~pm;   // Toggle AM/PM
                    end else if (hh == 8'h11) begin
                        hh <= 8'h12; // Transition from 11 to 12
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

endmodule