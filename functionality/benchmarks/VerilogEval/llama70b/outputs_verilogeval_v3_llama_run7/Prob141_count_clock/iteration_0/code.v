// Step 1: Define the Module and Ports
module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

// Step 2: Determine the Counter Requirements
// Define the counter variables
reg [3:0] hours;  // 2 BCD digits
reg [5:0] minutes;  // 2 BCD digits
reg [5:0] seconds;  // 2 BCD digits

// Step 3: Design the Counter Logic
// Implement the counter logic to increment the seconds, minutes, and hours counters based on the ena signal
always @(posedge clk) begin
    if (reset) begin
        // Step 4: Implement the Reset Logic
        // Reset the counters to their initial values
        hours <= 4'd12;  // 12:00 AM
        minutes <= 6'd0;
        seconds <= 6'd0;
        pm <= 1'b0;  // AM
    end else if (ena) begin
        // Increment the seconds counter
        if (seconds == 6'd59) begin
            seconds <= 6'd0;
            // Increment the minutes counter
            if (minutes == 6'd59) begin
                minutes <= 6'd0;
                // Increment the hours counter
                if (hours == 4'd12) begin
                    hours <= 4'd1;  // 01:00 AM
                    pm <= 1'b0;  // AM
                end else if (hours == 4'd11) begin
                    hours <= 4'd12;  // 12:00 PM
                    pm <= 1'b1;  // PM
                end else begin
                    hours <= hours + 4'd1;
                    // Toggle the AM/PM indicator when the hour counter reaches 12
                    if (hours == 4'd12) begin
                        pm <= 1'b1;  // PM
                    end else if (hours == 4'd1) begin
                        pm <= 1'b0;  // AM
                    end
                end
            end else begin
                minutes <= minutes + 6'd1;
            end
        end else begin
            seconds <= seconds + 6'd1;
        end
    end
end

// Step 5: Implement the BCD Encoding
// Assign the output signals based on the counter values
always @(*) begin
    // BCD encoding for hours
    if (hours < 4'd10) begin
        hh <= {4'd0, hours};
    end else begin
        hh <= {hours[3], 4'd0, hours[2:0]};
    end
    
    // BCD encoding for minutes and seconds
    mm <= {minutes[5:4], 4'd0, minutes[3:0]};
    ss <= {seconds[5:4], 4'd0, seconds[3:0]};
end

// Step 6: Assign the Output Signals
// Already implemented in the BCD encoding above

// Step 7: Test and Verify the Module
// This step is typically done using a testbench
// However, we can add some basic error checking to ensure the counters are not being incremented when reset is high
always @(posedge clk) begin
    if (reset && ena) begin
        $display("Error: ena signal is high while reset is high");
    end
end

// Additional error checking for invalid counter values
always @(posedge clk) begin
    if (hours > 4'd12 || minutes > 6'd59 || seconds > 6'd59) begin
        $display("Error: Invalid counter value");
    end
end

// Additional error checking for invalid AM/PM indicator
always @(posedge clk) begin
    if (pm != 1'b0 && pm != 1'b1) begin
        $display("Error: Invalid AM/PM indicator");
    end
end

// Additional error checking for edge cases
always @(posedge clk) begin
    if (hours == 4'd0) begin
        $display("Error: Hours counter is 0");
    end
    if (minutes == 6'd60) begin
        $display("Error: Minutes counter is 60");
    end
    if (seconds == 6'd60) begin
        $display("Error: Seconds counter is 60");
    end
end

// Additional comments for clarity
// The module uses a 12-hour clock with AM/PM indicator
// The counters are reset to 12:00 AM when the reset signal is high
// The counters are incremented when the ena signal is high

endmodule