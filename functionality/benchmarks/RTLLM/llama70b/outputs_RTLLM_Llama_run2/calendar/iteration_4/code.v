module calendar(
    input CLK,
    input RST,
    output reg [5:0] Hours,
    output reg [5:0] Mins,
    output reg [5:0] Secs
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration)

// Step 2: Initialize the registers for seconds, minutes, and hours
reg [5:0] seconds; // Register to store the current seconds value
reg [5:0] minutes; // Register to store the current minutes value
reg [5:0] hours;   // Register to store the current hours value

// Step 3: Implement the first always block for seconds
always @(posedge CLK or negedge RST) begin // Fix: Changed to negedge RST to work with active-low reset signal
    // Step 3: Check if the reset signal is active and set the seconds value to 0 if true
    if (~RST) begin // Fix: Changed to ~RST to work with active-low reset signal
        seconds <= 6'd0; // Initialize seconds to 0 on reset
    end else if (seconds == 6'd59) begin
        // Step 3: If the seconds value is 59, wrap around and set the seconds value to 0
        seconds <= 6'd0;
    end else begin
        // Step 3: Otherwise, increment the seconds value by 1
        seconds <= seconds + 1'd1;
    end
    // Assign the updated seconds value to the Secs output
    Secs <= seconds;
end

// Step 4: Implement the second always block for minutes
always @(posedge CLK or negedge RST) begin // Fix: Changed to negedge RST to work with active-low reset signal
    // Step 4: Check if the reset signal is active and set the minutes value to 0 if true
    if (~RST) begin // Fix: Changed to ~RST to work with active-low reset signal
        minutes <= 6'd0; // Initialize minutes to 0 on reset
    end else if (minutes == 6'd59 && seconds == 6'd59) begin
        // Step 4: If both the minutes and seconds values are 59, wrap around and set the minutes value to 0
        minutes <= 6'd0;
    end else if (seconds == 6'd59) begin
        // Step 4: If the seconds value is 59, increment the minutes value by 1
        minutes <= minutes + 1'd1;
    end
    // Assign the updated minutes value to the Mins output
    Mins <= minutes;
end

// Step 5: Implement the third always block for hours
always @(posedge CLK or negedge RST) begin // Fix: Changed to negedge RST to work with active-low reset signal
    // Step 5: Check if the reset signal is active and set the hours value to 0 if true
    if (~RST) begin // Fix: Changed to ~RST to work with active-low reset signal
        hours <= 6'd0; // Initialize hours to 0 on reset
    end else if (hours == 6'd23 && minutes == 6'd59 && seconds == 6'd59) begin
        // Step 5: If the hours, minutes, and seconds values are all at their maximum, wrap around and set the hours value to 0
        hours <= 6'd0;
    end else if (minutes == 6'd59 && seconds == 6'd59) begin
        // Step 5: If the minutes and seconds values are both 59, increment the hours value by 1
        if (hours < 6'd23) begin // Fix: Added a check to prevent hours from exceeding 23
            hours <= hours + 1'd1;
        end else begin
            hours <= 6'd0; // Fix: Wrap around hours to 0 if it exceeds 23
        end
    end
    // Assign the updated hours value to the Hours output
    Hours <= hours;
end

// Step 6: Assign the output values
// (Already done in the always blocks)

// Fix: Added a check to handle the case where RST is active-low
always @(negedge RST) begin
    seconds <= 6'd0;
    minutes <= 6'd0;
    hours <= 6'd0;
end

endmodule