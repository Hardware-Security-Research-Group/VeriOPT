module TopModule (
    input clk,        // Clock signal
    input reset,      // Active high synchronous reset
    input ena,        // Enable signal for clock increment
    output reg pm,    // AM/PM indicator
    output reg [7:0] hh, // Hours in BCD
    output reg [7:0] mm, // Minutes in BCD
    output reg [7:0] ss  // Seconds in BCD
);

// Parameters for maximum values in BCD
parameter MAX_HOURS = 8'h12; // BCD 12
parameter MAX_MIN_SEC = 8'h59; // BCD 59

// Always block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Fix: Ensure synchronous reset logic is prioritized and correct
    if (reset) begin
        hh <= 8'h12; // Reset hours to BCD 12
        mm <= 8'h00; // Reset minutes to BCD 00
        ss <= 8'h00; // Reset seconds to BCD 00
        pm <= 1'b0;  // Set to AM on reset
    end else if (ena) begin
        // Fix: Ensure increment logic maintains BCD constraints
        // Increment seconds
        if (ss == MAX_MIN_SEC) begin
            ss <= 8'h00;
            // Increment minutes when seconds wrap
            if (mm == MAX_MIN_SEC) begin
                mm <= 8'h00;
                // Increment hours when minutes wrap
                if (hh == MAX_HOURS) begin
                    hh <= 8'h01; // Wrap around to 1 after 12
                    // Toggle AM/PM when wrapping from 11 to 12
                    pm <= ~pm;
                end else begin
                    hh <= hh + 8'h01;
                end
            end else begin
                mm <= mm + 8'h01;
            end
        end else begin
            ss <= ss + 8'h01;
        end
    end
end

endmodule