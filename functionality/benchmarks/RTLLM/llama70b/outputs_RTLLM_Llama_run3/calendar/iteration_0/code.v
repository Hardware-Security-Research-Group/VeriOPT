module calendar(
    input CLK,
    input RST,
    output reg [5:0] Hours,
    output reg [5:0] Mins,
    output reg [5:0] Secs
);

// Implementation step 1: Seconds update
// Create an always block that triggers on the positive edge of the clock signal (posedge CLK) or the positive edge of the reset signal (posedge RST)
always @(posedge CLK or posedge RST) begin
    // Check if the reset signal is active (RST) and set the seconds value (Secs) to 0
    if (RST) begin
        Secs <= 6'd0; // Implementation step 1a: Reset seconds to 0
    end else if (Secs == 6'd59) begin
        // If the seconds value is 59, wrap around and set the seconds value to 0
        Secs <= 6'd0; // Implementation step 1b: Wrap around seconds
    end else begin
        // Otherwise, increment the seconds value by 1
        Secs <= Secs + 1'd1; // Implementation step 1c: Increment seconds
    end
end

// Implementation step 2: Minutes update
// Create another always block that triggers on the positive edge of the clock signal (posedge CLK) or the positive edge of the reset signal (posedge RST)
always @(posedge CLK or posedge RST) begin
    // Check if the reset signal is active (RST) and set the minutes value (Mins) to 0
    if (RST) begin
        Mins <= 6'd0; // Implementation step 2a: Reset minutes to 0
    end else if (Mins == 6'd59 && Secs == 6'd59) begin
        // If both the minutes and seconds values are 59, wrap around and set the minutes value to 0
        Mins <= 6'd0; // Implementation step 2b: Wrap around minutes
    end else if (Secs == 6'd59) begin
        // If the seconds value is 59, increment the minutes value by 1
        Mins <= Mins + 1'd1; // Implementation step 2c: Increment minutes
    end
end

// Implementation step 3: Hours update
// Create a third always block that triggers on the positive edge of the clock signal (posedge CLK) or the positive edge of the reset signal (posedge RST)
always @(posedge CLK or posedge RST) begin
    // Check if the reset signal is active (RST) and set the hours value (Hours) to 0
    if (RST) begin
        Hours <= 6'd0; // Implementation step 3a: Reset hours to 0
    end else if (Hours == 6'd23 && Mins == 6'd59 && Secs == 6'd59) begin
        // If the hours, minutes, and seconds values are all at their maximum (23, 59, and 59 respectively), wrap around and set the hours value to 0
        Hours <= 6'd0; // Implementation step 3b: Wrap around hours
    end else if (Mins == 6'd59 && Secs == 6'd59) begin
        // If the minutes and seconds values are both 59, increment the hours value by 1
        Hours <= Hours + 1'd1; // Implementation step 3c: Increment hours
    end
end

endmodule