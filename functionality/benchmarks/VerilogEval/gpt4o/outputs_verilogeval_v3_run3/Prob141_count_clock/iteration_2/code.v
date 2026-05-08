module TopModule (
    input clk,        // Clock signal
    input reset,      // Active high synchronous reset
    input ena,        // Enable signal for clock increment
    output reg pm,    // AM/PM indicator
    output reg [7:0] hh, // Hours in BCD
    output reg [7:0] mm, // Minutes in BCD
    output reg [7:0] ss  // Seconds in BCD
);

// Parameters for maximum values
parameter MAX_HOURS = 8'd12;
parameter MAX_MIN_SEC = 8'd59;

// Always block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Fix: Implementing the synchronous reset logic with correct assignments
    if (reset) begin
        // Fix: Reset the time to 12:00:00 AM
        hh <= 8'd12; // Ensure reset sets hours to 12
        mm <= 8'd0;  // Reset minutes to 00
        ss <= 8'd0;  // Reset seconds to 00
        pm <= 1'b0;  // Set to AM on reset
    end else if (ena) begin
        // Fix: Enable logic for clock counting with BCD constraints
        // Increment seconds
        if (ss == MAX_MIN_SEC) begin
            ss <= 8'd0;
            // Increment minutes when seconds reach 60
            if (mm == MAX_MIN_SEC) begin
                mm <= 8'd0;
                // Increment hours when minutes reach 60
                if (hh == MAX_HOURS) begin
                    hh <= 8'd1; // Wrap around to 1 after 12
                    // Toggle AM/PM when hours wrap from 11 to 12
                    pm <= ~pm;
                end else begin
                    hh <= hh + 8'd1;
                end
            end else begin
                mm <= mm + 8'd1;
            end
        end else begin
            ss <= ss + 8'd1;
        end
    end
    // Ensure outputs are automatically updated due to use of registers
end

endmodule