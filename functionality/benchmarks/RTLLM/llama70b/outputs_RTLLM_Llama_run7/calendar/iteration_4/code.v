module calendar(
    input CLK,
    input RST,
    output reg [5:0] Hours,
    output reg [5:0] Mins,
    output reg [5:0] Secs
);

// Declare the registers for seconds, minutes, and hours
reg [5:0] seconds;  // seconds counter
reg [5:0] minutes;  // minutes counter
reg [5:0] hours;    // hours counter

// Always block for seconds counter
always @(posedge CLK or posedge RST) begin
    // Reset the seconds counter if RST is high
    if (RST) begin
        seconds <= 6'd0;
    end else if (seconds == 6'd59) begin
        // Wrap around to 0 when seconds reaches 59
        seconds <= 6'd0;
    end else begin
        // Increment the seconds counter
        seconds <= seconds + 1'd1;
    end
end

// Always block for minutes counter
always @(posedge CLK or posedge RST) begin
    // Reset the minutes counter if RST is high
    if (RST) begin
        minutes <= 6'd0;
    end else if (seconds == 6'd0) begin
        if (minutes == 6'd59) begin
            // Wrap around to 0 when minutes reaches 60
            minutes <= 6'd0;
        end else begin
            // Increment the minutes counter when seconds wraps around to 0
            minutes <= minutes + 1'd1;
        end
    end else begin
        // Keep the minutes counter unchanged
        minutes <= minutes;
    end
end

// Always block for hours counter
always @(posedge CLK or posedge RST) begin
    // Reset the hours counter if RST is high
    if (RST) begin
        hours <= 6'd0;
    end else if (minutes == 6'd0 && seconds == 6'd0) begin
        if (hours == 6'd23) begin
            // Wrap around to 0 when hours reaches 24
            hours <= 6'd0;
        end else begin
            // Increment the hours counter when minutes wraps around to 0
            hours <= hours + 1'd1;
        end
    end else begin
        // Keep the hours counter unchanged
        hours <= hours;
    end
end

// Assign the output ports
always @(posedge CLK or posedge RST) begin
    // Assign the values of the registers to the output ports
    Secs <= seconds;
    Mins <= minutes;
    Hours <= hours;
end

// Fix: Added a check to prevent overflow of hours, minutes, and seconds counters
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // Reset the counters if RST is high
        seconds <= 6'd0;
        minutes <= 6'd0;
        hours <= 6'd0;
    end else begin
        // Check if the hours counter has exceeded its maximum value
        if (hours > 6'd23) begin
            hours <= 6'd0;
        end
        // Check if the minutes counter has exceeded its maximum value
        if (minutes > 6'd59) begin
            minutes <= 6'd0;
        end
        // Check if the seconds counter has exceeded its maximum value
        if (seconds > 6'd59) begin
            seconds <= 6'd0;
        end
    end
end

// Fix: Improved code readability by adding comments and using consistent spacing
// Fix: Used meaningful variable names for better readability

endmodule