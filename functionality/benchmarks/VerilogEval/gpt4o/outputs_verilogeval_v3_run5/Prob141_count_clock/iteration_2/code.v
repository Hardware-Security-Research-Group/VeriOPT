module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

// Parameters for time limits
parameter MAX_HOURS = 12;
parameter MAX_MIN_SEC = 59;
parameter MIN_HOURS = 1;

// Internal registers for BCD counters
reg [3:0] tens_hours, ones_hours;
reg [3:0] tens_minutes, ones_minutes;
reg [3:0] tens_seconds, ones_seconds;

// Step 2: Reset Logic
always @(posedge clk) begin
    if (reset) begin
        // Reset the clock to 12:00:00 AM
        tens_hours <= 1; // Represents "1" in "12"
        ones_hours <= 2; // Represents "2" in "12"
        tens_minutes <= 0;
        ones_minutes <= 0;
        tens_seconds <= 0;
        ones_seconds <= 0;
        pm <= 0; // AM
    end else if (ena) begin
        // Step 4: Seconds Counter
        if (ones_seconds == 9) begin
            ones_seconds <= 0;
            if (tens_seconds == 5) begin
                tens_seconds <= 0;
                // Step 5: Minutes Counter
                if (ones_minutes == 9) begin
                    ones_minutes <= 0;
                    if (tens_minutes == 5) begin
                        tens_minutes <= 0;
                        // Step 6: Hours Counter
                        if (ones_hours == 2 && tens_hours == 1) begin
                            // Fix: Correct transition from 11:59:59 to 12:00:00 and toggle AM/PM
                            ones_hours <= 1;
                            tens_hours <= 0;
                            pm <= ~pm; // Toggle AM/PM
                        end else begin
                            if (ones_hours == 9) begin
                                ones_hours <= 0;
                                tens_hours <= tens_hours + 1;
                            end else begin
                                ones_hours <= ones_hours + 1;
                            end
                        end
                    end else begin
                        tens_minutes <= tens_minutes + 1;
                    end
                end else begin
                    ones_minutes <= ones_minutes + 1;
                end
            end else begin
                tens_seconds <= tens_seconds + 1;
            end
        end else begin
            ones_seconds <= ones_seconds + 1;
        end
    end
end

// Step 8: Output Assignments
always @(*) begin
    hh = {tens_hours, ones_hours};
    mm = {tens_minutes, ones_minutes};
    ss = {tens_seconds, ones_seconds};
end

endmodule