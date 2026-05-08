module TopModule (
    input clk,        // Clock signal
    input reset,      // Active high synchronous reset
    input ena,        // Enable signal for clock increment
    output reg pm,    // AM/PM indicator
    output reg [7:0] hh, // Hours in BCD
    output reg [7:0] mm, // Minutes in BCD
    output reg [7:0] ss  // Seconds in BCD
);

// Always block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Fix: Ensure synchronous reset logic is prioritized and correct
    if (reset) begin
        hh <= 8'h12; // Reset hours to BCD 12
        mm <= 8'h00; // Reset minutes to BCD 00
        ss <= 8'h00; // Reset seconds to BCD 00
        pm <= 1'b0;  // Set to AM on reset
    end else if (ena) begin
        // Fix: Use BCD arithmetic for increments
        // Increment seconds
        if (ss[3:0] == 4'h9) begin
            if (ss[7:4] == 4'h5) begin
                ss <= 8'h00; // Wrap seconds
                // Increment minutes
                if (mm[3:0] == 4'h9) begin
                    if (mm[7:4] == 4'h5) begin
                        mm <= 8'h00; // Wrap minutes
                        // Increment hours
                        if (hh[3:0] == 4'h9) begin
                            hh[3:0] <= 4'h0;
                            if (hh[7:4] == 4'h1) begin
                                hh[7:4] <= 4'h0;
                                pm <= ~pm; // Toggle AM/PM
                            end else begin
                                hh[7:4] <= hh[7:4] + 4'h1;
                            end
                        end else if (hh == 8'h11) begin
                            hh <= 8'h12; // Wrap to 12
                            pm <= ~pm; // Toggle AM/PM
                        end else begin
                            hh <= hh + 8'h1;
                        end
                    end else begin
                        mm[7:4] <= mm[7:4] + 4'h1;
                        mm[3:0] <= 4'h0;
                    end
                end else begin
                    mm[3:0] <= mm[3:0] + 4'h1;
                end
            end else begin
                ss[7:4] <= ss[7:4] + 4'h1;
                ss[3:0] <= 4'h0;
            end
        end else begin
            ss[3:0] <= ss[3:0] + 4'h1;
        end
    end
end

endmodule