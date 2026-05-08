module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

// Step 1: Module Declaration
// Declared the module TopModule with specified input and output ports.

// Step 2: Synchronous Reset Logic
always @(posedge clk) begin
    if (reset) begin
        // When reset is active, set time to 12:00:00 AM
        hh <= 8'b0001_0010; // 12 in BCD
        mm <= 8'b0000_0000; // 00 in BCD
        ss <= 8'b0000_0000; // 00 in BCD
        pm <= 0;           // AM
    end else if (ena) begin
        // Step 3: Enable Logic
        // Increment seconds when ena is high
        if (ss == 8'b0101_1001) begin // 59 in BCD
            ss <= 8'b0000_0000;       // Reset seconds to 00
            // Step 4: Minute and Hour Handling
            if (mm == 8'b0101_1001) begin // 59 in BCD
                mm <= 8'b0000_0000;       // Reset minutes to 00
                // Handle hour and AM/PM switching
                if (hh == 8'b0001_0010) begin // 12 in BCD
                    hh <= 8'b0000_0001;       // Reset hour to 1
                    pm <= ~pm;               // Toggle AM/PM when transitioning from 11:59:59 to 12:00:00
                end else if (hh == 8'b0001_0001) begin // 11 in BCD
                    hh <= 8'b0001_0010;       // Increment hour to 12
                end else begin
                    hh <= hh + 8'b0000_0001; // Increment hour in BCD
                end
            end else begin
                // Increment minutes in BCD
                if (mm[3:0] == 4'b1001) begin // If units digit is 9
                    mm <= {mm[7:4] + 4'b0001, 4'b0000}; // Increment tens digit
                end else begin
                    mm <= mm + 8'b0000_0001; // Increment minutes in BCD
                end
            end
        end else begin
            // Increment seconds in BCD
            if (ss[3:0] == 4'b1001) begin // If units digit is 9
                ss <= {ss[7:4] + 4'b0001, 4'b0000}; // Increment tens digit
            end else begin
                ss <= ss + 8'b0000_0001; // Increment seconds in BCD
            end
        end
    end
end

// Step 6: Output Assignments
// Outputs are already assigned in the always block

endmodule