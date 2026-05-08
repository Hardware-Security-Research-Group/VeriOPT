module calendar(
    input CLK,
    input RST,
    output reg [5:0] Hours,
    output reg [5:0] Mins,
    output reg [5:0] Secs
);

// Step 1: Declare the module and its ports
// The module name is "calendar" with input ports CLK and RST, and output ports Hours, Mins, and Secs.
// The widths of the output ports are defined as 6 bits each.

// Step 2: Initialize the registers for seconds, minutes, and hours
// Declare three 6-bit registers, Secs, Mins, and Hours, to store the current values of seconds, minutes, and hours.
reg [5:0] Secs; // Initialize Secs to 0
reg [5:0] Mins; // Initialize Mins to 0
reg [5:0] Hours; // Initialize Hours to 0

// Step 3: Implement the first always block for seconds
// Create an always block that triggers on the positive edge of the clock signal (posedge CLK) or the positive edge of the reset signal (posedge RST).
always @(posedge CLK or posedge RST) begin
    // Step 3: Implement the logic for seconds
    // Inside the always block, check if the reset signal is active (RST) and set the seconds value (Secs) to 0.
    if (RST) begin
        // Reset Secs to 0
        Secs <= 6'd0;
    end else if (Secs == 6'd59) begin
        // If the seconds value is 59, wrap it around and set the seconds value to 0.
        Secs <= 6'd0;
    end else begin
        // Otherwise, increment the seconds value by 1.
        Secs <= Secs + 1'd1;
    end
end

// Step 4: Implement the second always block for minutes
// Create another always block that triggers on the positive edge of the clock signal (posedge CLK) or the positive edge of the reset signal (posedge RST).
always @(posedge CLK or posedge RST) begin
    // Step 4: Implement the logic for minutes
    // Inside the always block, check if the reset signal is active (RST) and set the minutes value (Mins) to 0.
    if (RST) begin
        // Reset Mins to 0
        Mins <= 6'd0;
    end else if (Mins == 6'd59 && Secs == 6'd59) begin
        // If both the minutes and seconds values are 59, wrap the minutes value around and set it to 0.
        Mins <= 6'd0;
    end else if (Secs == 6'd59) begin
        // If the seconds value is 59, increment the minutes value by 1.
        if (Mins < 6'd59) begin
            Mins <= Mins + 1'd1;
        end else begin
            Mins <= 6'd0;
        end
    end else begin
        // Otherwise, keep the minutes value unchanged.
        Mins <= Mins;
    end
end

// Step 5: Implement the third always block for hours
// Create another always block that triggers on the positive edge of the clock signal (posedge CLK) or the positive edge of the reset signal (posedge RST).
always @(posedge CLK or posedge RST) begin
    // Step 5: Implement the logic for hours
    // Inside the always block, check if the reset signal is active (RST) and set the hours value (Hours) to 0.
    if (RST) begin
        // Reset Hours to 0
        Hours <= 6'd0;
    end else if (Hours == 6'd23 && Mins == 6'd59 && Secs == 6'd59) begin
        // If the hours, minutes, and seconds values are all at their maximum (23, 59, and 59 respectively), wrap the hours value around and set it to 0.
        Hours <= 6'd0;
    end else if (Mins == 6'd59 && Secs == 6'd59) begin
        // If the minutes and seconds values are both 59, increment the hours value by 1.
        if (Hours < 6'd23) begin
            Hours <= Hours + 1'd1;
        end else begin
            Hours <= 6'd0;
        end
    end else begin
        // Otherwise, keep the hours value unchanged.
        Hours <= Hours;
    end
end

endmodule