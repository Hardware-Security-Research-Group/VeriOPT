module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

    // Function to increment a BCD value
    function [7:0] bcd_increment;
        input [7:0] bcd_value;
        begin
            if (bcd_value[3:0] == 4'h9) begin
                bcd_increment[3:0] = 4'h0;
                bcd_increment[7:4] = bcd_value[7:4] + 1;
            end else begin
                bcd_increment = bcd_value + 1;
            end
            
            if (bcd_increment[7:4] == 4'hA) begin
                bcd_increment[7:4] = 4'h0;
            end
        end
    endfunction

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
            // Fix: Increment seconds using BCD logic
            if (ss == 8'h59) begin
                ss <= 8'h00; // Reset seconds to 00

                // Fix: Check minute overflow and increment minutes using BCD logic
                if (mm == 8'h59) begin
                    mm <= 8'h00; // Reset minutes to 00

                    // Fix: Check hour overflow and handle AM/PM transition using BCD logic
                    if (hh == 8'h12) begin
                        hh <= 8'h01; // Reset hours to 01
                        pm <= ~pm;   // Toggle AM/PM
                    end else if (hh == 8'h11) begin
                        hh <= 8'h12; // Transition from 11 to 12
                    end else begin
                        hh <= bcd_increment(hh); // Increment hours
                    end
                end else begin
                    mm <= bcd_increment(mm); // Increment minutes
                end
            end else begin
                ss <= bcd_increment(ss); // Increment seconds
            end
        end
    end

endmodule