module TopModule (
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

// Step 2: Reset Logic - Set the clock to "12:00 AM" on reset
always @(posedge clk) begin
    if (reset) begin
        // Step 2a: Set hours to 12 in BCD (12 = 8'b0001_0010)
        hh <= 8'b0001_0010;
        // Step 2b: Set minutes to 00 in BCD (00 = 8'b0000_0000)
        mm <= 8'b0000_0000;
        // Step 2c: Set seconds to 00 in BCD (00 = 8'b0000_0000)
        ss <= 8'b0000_0000;
        // Step 2d: Set PM indicator to 0 (AM)
        pm <= 1'b0;
    end else if (ena) begin
        // Step 3: Enable Logic - Check if ena is high to increment time

        // Step 4: Seconds Counter - Increment seconds
        if (ss == 8'b0101_1001) begin // If seconds reach 59
            ss <= 8'b0000_0000; // Reset seconds to 00
            
            // Step 5: Minutes Counter - Increment minutes
            if (mm == 8'b0101_1001) begin // If minutes reach 59
                mm <= 8'b0000_0000; // Reset minutes to 00
                
                // Step 6: Hours Counter - Increment hours
                if (hh == 8'b0001_0010) begin // If hours reach 12
                    hh <= 8'b0000_0001; // Reset hours to 01
                    
                    // Step 7: AM/PM Indicator - Toggle pm signal correctly
                    if (ss == 8'b0101_1001 && mm == 8'b0101_1001) begin
                        pm <= ~pm; // Toggle PM only when both minutes and seconds are at maximum
                    end
                end else if (hh == 8'b0000_1001) begin // If hours reach 09
                    hh <= 8'b0001_0000; // Increment to 10
                end else if (hh == 8'b0001_0000) begin // If hours reach 10
                    hh <= 8'b0001_0001; // Increment to 11
                end else if (hh == 8'b0001_0001) begin // If hours reach 11
                    hh <= 8'b0001_0010; // Increment to 12
                end else begin
                    hh <= hh + 8'b0000_0001; // Increment hours
                end
            end else if (mm[3:0] == 4'b1001) begin // If low BCD digit of minutes is 9
                mm <= {mm[7:4] + 1'b1, 4'b0000}; // Increment high BCD digit and reset low
            end else begin
                mm <= mm + 8'b0000_0001; // Increment minutes
            end
        end else if (ss[3:0] == 4'b1001) begin // If low BCD digit of seconds is 9
            ss <= {ss[7:4] + 1'b1, 4'b0000}; // Increment high BCD digit and reset low
        end else begin
            ss <= ss + 8'b0000_0001; // Increment seconds
        end
    end
end

endmodule