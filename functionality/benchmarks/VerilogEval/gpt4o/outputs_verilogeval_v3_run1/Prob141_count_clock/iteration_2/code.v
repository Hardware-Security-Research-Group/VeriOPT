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
            // Step 3: Increment Seconds with BCD logic
            if (ss[3:0] == 4'd9) begin
                ss[3:0] <= 4'd0;
                if (ss[7:4] == 4'd5) begin
                    // Proper rollover from 59 to 00 for seconds
                    ss[7:4] <= 4'd0;
                    // Step 4: Increment Minutes with BCD logic
                    if (mm[3:0] == 4'd9) begin
                        mm[3:0] <= 4'd0;
                        if (mm[7:4] == 4'd5) begin
                            // Proper rollover from 59 to 00 for minutes
                            mm[7:4] <= 4'd0;
                            // Step 5: Increment Hours with BCD logic
                            if (hh == MAX_HOURS) begin
                                // Correctly handle rollover from 12 to 1 for hours
                                hh <= MIN_HOURS;
                                // Step 6: Toggle AM/PM
                                pm <= ~pm; // Toggle PM when rolling over from 12 to 1
                            end else if (hh == 8'b00010001) begin // BCD for 11
                                // Toggle PM when transitioning from 11:59:59 to 12:00:00
                                pm <= ~pm;
                                hh <= MAX_HOURS; // Roll over to 12
                            end else if (hh[3:0] == 4'd9) begin
                                hh[3:0] <= 4'd0;
                                hh[7:4] <= hh[7:4] + 4'd1;
                            end else begin
                                hh[3:0] <= hh[3:0] + 4'd1;
                            end
                        end else begin
                            mm[7:4] <= mm[7:4] + 4'd1;
                        end
                    end else begin
                        mm[3:0] <= mm[3:0] + 4'd1;
                    end
                end else begin
                    ss[7:4] <= ss[7:4] + 4'd1;
                end
            end else begin
                ss[3:0] <= ss[3:0] + 4'd1;
            end
        end
    end
endmodule