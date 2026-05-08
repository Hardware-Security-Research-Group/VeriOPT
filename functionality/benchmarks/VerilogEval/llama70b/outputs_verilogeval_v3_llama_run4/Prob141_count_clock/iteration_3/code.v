module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

// Step 1: Declare the module and its ports
// (already done in the module declaration)

// Step 2: Define the counters and their behavior
reg [3:0] hours; // hours counter (4 bits to represent 1-12)
reg [5:0] minutes; // minutes counter (6 bits to represent 0-59)
reg [5:0] seconds; // seconds counter (6 bits to represent 0-59)

// Step 3: Implement the clock logic
always @(posedge clk) begin
    // Check for reset condition
    if (reset) begin
        // Reset all counters to their initial values
        hours <= 0; // Fix: Reset hours to 0 (12:00:00 AM)
        minutes <= 0;
        seconds <= 0;
        pm <= 0; // Fix: Reset pm to 0 (AM)
    end else if (ena) begin
        // Increment seconds counter
        if (seconds == 59) begin
            seconds <= 0;
            // Increment minutes counter
            if (minutes == 59) begin
                minutes <= 0;
                // Increment hours counter
                if (hours == 11) begin // 11 represents 11:00:00 AM
                    hours <= 0; // 0 represents 12:00:00 PM
                    pm <= 1; // Set pm to 1 (PM)
                end else begin
                    hours <= hours + 1;
                end
            end else begin
                minutes <= minutes + 1;
            end
        end else begin
            seconds <= seconds + 1;
        end
    end
end

// Step 4: Implement the BCD encoding
// Convert binary values to BCD digits
always @(hours, minutes, seconds) begin
    // Convert hours to BCD
    hh <= {1'b0, hours[3], hours[2], hours[1], hours[0], 1'b0, 1'b0, 1'b0};
    // Convert minutes to BCD
    mm <= {1'b0, minutes[5], minutes[4], minutes[3], minutes[2], minutes[1], minutes[0], 1'b0};
    // Convert seconds to BCD
    ss <= {1'b0, seconds[5], seconds[4], seconds[3], seconds[2], seconds[1], seconds[0], 1'b0};
end

// Step 5: Implement the AM/PM logic
always @(hours) begin
    // Determine the condition for setting the pm signal
    if (hours == 0) begin // 0 represents 12:00:00 PM
        pm <= 1'b1; // Set pm to 1 (PM)
    end else if (hours == 12) begin
        pm <= 1'b0; // Set pm to 0 (AM)
    end else if (hours > 6) begin
        pm <= 1'b1; // Set pm to 1 (PM)
    end else begin
        pm <= 1'b0; // Set pm to 0 (AM)
    end
end

// Step 6: Implement the synchronous reset logic
// (already done in the clock logic)

endmodule