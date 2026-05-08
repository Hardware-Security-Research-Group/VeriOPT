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
reg [5:0] secs_reg; // Register for seconds
reg [5:0] mins_reg; // Register for minutes
reg [5:0] hours_reg; // Register for hours

// Step 3: Implement the first always block for seconds
always @(posedge CLK or posedge RST) begin
    // Check if the reset signal is active (RST) and set the seconds value (Secs) to 0
    if (RST) begin
        secs_reg <= 6'd0; // Reset seconds to 0
    end else begin
        // If the seconds value is 59, wrap around and set the seconds value to 0
        if (secs_reg == 6'd59) begin
            secs_reg <= 6'd0; // Wrap around seconds to 0
        end else begin
            // Otherwise, increment the seconds value by 1
            secs_reg <= secs_reg + 6'd1; // Increment seconds by 1
        end
    end
end

// Step 4: Implement the second always block for minutes
always @(posedge CLK or posedge RST) begin
    // Check if the reset signal is active (RST) and set the minutes value (Mins) to 0
    if (RST) begin
        mins_reg <= 6'd0; // Reset minutes to 0
    end else begin
        // If both the minutes and seconds values are 59, wrap around and set the minutes value to 0
        if (mins_reg == 6'd59 && secs_reg == 6'd59) begin
            mins_reg <= 6'd0; // Wrap around minutes to 0
        end else if (secs_reg == 6'd59) begin
            // If the seconds value is 59, increment the minutes value by 1
            mins_reg <= mins_reg + 6'd1; // Increment minutes by 1
        end else begin
            // Otherwise, keep the minutes value unchanged
            mins_reg <= mins_reg; // Keep minutes unchanged
        end
    end
end

// Step 5: Implement the third always block for hours
always @(posedge CLK or posedge RST) begin
    // Check if the reset signal is active (RST) and set the hours value (Hours) to 0
    if (RST) begin
        hours_reg <= 6'd0; // Reset hours to 0
    end else begin
        // If the hours, minutes, and seconds values are all at their maximum (23, 59, and 59 respectively), wrap around and set the hours value to 0
        if (hours_reg == 6'd23 && mins_reg == 6'd59 && secs_reg == 6'd59) begin
            hours_reg <= 6'd0; // Wrap around hours to 0
        end else if (mins_reg == 6'd59 && secs_reg == 6'd59) begin
            // If the minutes and seconds values are both 59, increment the hours value by 1
            if (hours_reg < 6'd23) begin
                hours_reg <= hours_reg + 6'd1; // Increment hours by 1
            end else begin
                hours_reg <= 6'd0; // Wrap around hours to 0
            end
        end else begin
            // Otherwise, keep the hours value unchanged
            hours_reg <= hours_reg; // Keep hours unchanged
        end
    end
end

// Step 6: Assign the output ports
assign Hours = hours_reg; // Assign hours_reg to output Hours
assign Mins = mins_reg; // Assign mins_reg to output Mins
assign Secs = secs_reg; // Assign secs_reg to output Secs

endmodule