// Define the module and its ports
module calendar(
    input CLK,
    input RST,
    output reg [5:0] Hours,
    output reg [5:0] Mins,
    output reg [5:0] Secs
);

// Step 1: Define parameters for the maximum values of seconds, minutes, and hours
parameter MAX_SECS = 59;
parameter MAX_MINS = 59;
parameter MAX_HOURS = 23;

// Initialize variables for seconds, minutes, and hours
reg [5:0] secs; // Step 2: Initialize seconds variable
reg [5:0] mins; // Step 2: Initialize minutes variable
reg [5:0] hours; // Step 2: Initialize hours variable

// Step 3: Implement the seconds update logic
always @(posedge CLK or negedge RST) begin
    // Step 3a: Check if the reset signal is active and set seconds to 0
    if (~RST) begin
        // Fix 1: Set seconds to 0 when reset signal is active low
        secs <= 0;
    end 
    // Step 3b: If seconds is at its maximum, wrap around to 0
    else if (secs == MAX_SECS) begin
        // Fix 2: Wrap around seconds to 0 when it reaches its maximum value
        secs <= 0;
    end 
    // Step 3c: Otherwise, increment seconds by 1
    else begin
        // Fix 3: Increment seconds by 1 when it is not at its maximum value
        secs <= secs + 1;
    end
end

// Step 4: Implement the minutes update logic
always @(posedge CLK or negedge RST) begin
    // Step 4a: Check if the reset signal is active and set minutes to 0
    if (~RST) begin
        // Fix 4: Set minutes to 0 when reset signal is active low
        mins <= 0;
    end 
    // Step 4b: If minutes and seconds are both at their maximum, wrap around to 0
    else if (mins == MAX_MINS && secs == MAX_SECS) begin
        // Fix 5: Wrap around minutes to 0 when minutes and seconds are both at their maximum
        mins <= 0;
    end 
    // Step 4c: If seconds is at its maximum, increment minutes by 1
    else if (secs == MAX_SECS) begin
        // Fix 6: Increment minutes by 1 when seconds is at its maximum
        mins <= mins + 1;
    end 
    // Step 4d: Otherwise, keep minutes unchanged
    else begin
        // Fix 7: Keep minutes unchanged when seconds is not at its maximum
        mins <= mins;
    end
end

// Step 5: Implement the hours update logic
always @(posedge CLK or negedge RST) begin
    // Step 5a: Check if the reset signal is active and set hours to 0
    if (~RST) begin
        // Fix 8: Set hours to 0 when reset signal is active low
        hours <= 0;
    end 
    // Step 5b: If hours, minutes, and seconds are all at their maximum, wrap around to 0
    else if (hours == MAX_HOURS && mins == MAX_MINS && secs == MAX_SECS) begin
        // Fix 9: Wrap around hours to 0 when hours, minutes, and seconds are all at their maximum
        hours <= 0;
    end 
    // Step 5c: If minutes and seconds are both at their maximum, increment hours by 1
    else if (mins == MAX_MINS && secs == MAX_SECS) begin
        // Fix 10: Check if hours value exceeds its maximum value (23) when incrementing it
        if (hours == MAX_HOURS) begin
            // Fix 11: Wrap around hours to 0 when it exceeds its maximum value
            hours <= 0;
        end else begin
            // Fix 12: Increment hours by 1 when it does not exceed its maximum value
            hours <= hours + 1;
        end
    end 
    // Step 5d: Otherwise, keep hours unchanged
    else begin
        // Fix 13: Keep hours unchanged when minutes and seconds are not both at their maximum
        hours <= hours;
    end
end

// Step 6: Assign output values
// Step 6a: Assign seconds output
assign Secs = secs;
// Step 6b: Assign minutes output
assign Mins = mins;
// Step 6c: Assign hours output
assign Hours = hours;

// Fix 14: Added comments to explain the logic behind the hours, minutes, and seconds updates
// The hours, minutes, and seconds updates are based on the following logic:
// - When the reset signal is active low, all values are set to 0.
// - When seconds is at its maximum, it wraps around to 0.
// - When minutes and seconds are both at their maximum, minutes wraps around to 0.
// - When hours, minutes, and seconds are all at their maximum, hours wraps around to 0.
// - Otherwise, the values are incremented by 1.

// Fix 15: Check if the reference.txt file contains enough data to cover the entire range of tests
// This fix is implemented in the testbench, not in the design module.

// Fix 16: Include error handling to handle cases where the file cannot be read or is not in the correct format
// This fix is also implemented in the testbench.

endmodule