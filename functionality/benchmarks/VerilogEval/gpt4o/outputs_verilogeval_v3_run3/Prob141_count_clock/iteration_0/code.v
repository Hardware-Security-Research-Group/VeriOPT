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
    // Step 2: Implementing the synchronous reset logic
    if (reset) begin
        // Reset the time to 12:00:00 AM
        hh <= 8'd12;
        mm <= 8'd0;
        ss <= 8'd0;
        pm <= 1'b0; // AM
    end else if (ena) begin
        // Step 3: Enable logic for clock counting
        // Increment seconds
        if (ss == MAX_MIN_SEC) begin
            ss <= 8'd0;
            // Increment minutes when seconds reach 60
            if (mm == MAX_MIN_SEC) begin
                mm <= 8'd0;
                // Increment hours when minutes reach 60
                if (hh == MAX_HOURS) begin
                    hh <= 8'd1;
                    // Step 4: Toggle AM/PM when hours wrap from 11 to 12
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
    // Step 5: Outputs are automatically updated due to use of registers
end

// Step 6: Ensure BCD formatting (already considered as 8-bit registers)

endmodule