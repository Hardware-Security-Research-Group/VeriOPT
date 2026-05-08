module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

// Step 1: Define the module and its ports
// (Already done in the module declaration)

// Step 2: Initialize the counters and variables
reg [3:0] hours;
reg [5:0] minutes;
reg [5:0] seconds;
reg reset_sync; // Fix: Add a sync reset signal

// Step 3: Implement the clock increment logic
always @(posedge clk) begin
    // Fix: Sync the reset signal
    reset_sync <= reset;
    if (reset_sync) begin
        // Reset the hours, minutes, and seconds counters to 0
        // Fix: Reset hours to 12 instead of 0
        hours <= 4'd12; // Reset hours to 12
        minutes <= 6'd0;
        seconds <= 6'd0;
        // Reset the am/pm indicator to AM (pm = 0)
        pm <= 1'd0;
    end else if (ena) begin
        // Increment the seconds counter
        if (seconds < 6'd59) begin
            seconds <= seconds + 1'd1;
        end else begin
            seconds <= 6'd0;
            // Increment the minutes counter
            if (minutes < 6'd59) begin
                minutes <= minutes + 1'd1;
            end else begin
                minutes <= 6'd0;
                // Increment the hours counter
                if (hours < 4'd12) begin
                    hours <= hours + 1'd1;
                end else begin
                    hours <= 4'd1;
                    // Toggle the am/pm indicator (pm)
                    pm <= ~pm;
                end
            end
        end
    end else begin
        // Fix: Handle the case where ena is low
        // Do nothing
    end
end

// Step 4: Implement the reset logic
// (Already done in the clock increment logic)

// Step 5: Convert the counters to BCD
always @(*) begin
    // Convert the hours counter to BCD
    if (hours < 4'd10) begin
        hh <= {4'd0, hours};
    end else begin
        hh <= {4'd1, hours - 4'd10};
    end
    // Convert the minutes counter to BCD
    mm <= {1'd0, minutes[5:4], minutes[3:0]};
    // Convert the seconds counter to BCD
    ss <= {1'd0, seconds[5:4], seconds[3:0]};
end

// Step 6: Assign the am/pm indicator
// (Already done in the clock increment logic)

endmodule