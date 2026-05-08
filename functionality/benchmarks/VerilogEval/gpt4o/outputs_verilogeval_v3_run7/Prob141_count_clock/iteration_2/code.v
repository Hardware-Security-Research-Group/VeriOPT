module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

// Parameters for maximum BCD values
localparam BCD_MAX_HOURS = 8'h12; // BCD for 12
localparam BCD_MAX_MIN_SEC = 8'h59; // BCD for 59

// Always block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Step 1: Reset Logic with priority
    if (reset) begin
        // Ensure reset sets clock to 12:00:00 AM
        hh <= 8'h12; // BCD 12
        mm <= 8'h00; // BCD 00
        ss <= 8'h00; // BCD 00
        pm <= 1'b0;  // AM
    end else if (ena) begin
        // Step 2: Enable Logic
        // Increment the seconds in BCD
        if (ss == BCD_MAX_MIN_SEC) begin
            ss <= 8'h00; // Reset seconds to 00
            if (mm == BCD_MAX_MIN_SEC) begin
                mm <= 8'h00; // Reset minutes to 00
                if (hh == BCD_MAX_HOURS) begin
                    hh <= 8'h01; // Reset hours to 01
                    pm <= ~pm;   // Toggle AM/PM
                end else if (hh == 8'h11) begin
                    hh <= 8'h12; // Special case for 11 to 12
                end else begin
                    hh <= hh + 8'h01; // Increment hours in BCD
                end
            end else begin
                mm <= mm + 8'h01; // Increment minutes in BCD
            end
        end else begin
            ss <= ss + 8'h01; // Increment seconds in BCD
        end
    end
end

endmodule