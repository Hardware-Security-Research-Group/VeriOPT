module calendar(
    input CLK,
    input RST,
    output reg [5:0] Hours,
    output reg [5:0] Mins,
    output reg [5:0] Secs
);

// Implementation Step 2: Define the registers for seconds, minutes, and hours
reg [5:0] secs_reg;
reg [5:0] mins_reg;
reg [5:0] hours_reg;

// Implementation Step 3: Implement the first always block for seconds
always @(posedge CLK or posedge RST) begin
    // Implementation Step 3: Check if the reset signal is active (RST) and set the seconds value (Secs) to 0
    if (RST) begin
        secs_reg <= 6'd0;
    end else if (secs_reg == 6'd59) begin
        // Implementation Step 3: If the seconds value is 59, wrap around and set the seconds value to 0
        secs_reg <= 6'd0;
    end else begin
        // Implementation Step 3: Otherwise, increment the seconds value by 1
        secs_reg <= secs_reg + 1'd1;
    end
end

// Implementation Step 4: Implement the second always block for minutes
always @(posedge CLK or posedge RST) begin
    // Implementation Step 4: Check if the reset signal is active (RST) and set the minutes value (Mins) to 0
    if (RST) begin
        mins_reg <= 6'd0;
    end else if (secs_reg == 6'd59 && mins_reg == 6'd59) begin
        // Implementation Step 4: If both the minutes and seconds values are 59, wrap around and set the minutes value to 0
        mins_reg <= 6'd0;
    end else if (secs_reg == 6'd59) begin
        // Implementation Step 4: If the seconds value is 59, increment the minutes value by 1
        mins_reg <= mins_reg + 1'd1;
    end else begin
        // Implementation Step 4: Otherwise, keep the minutes value unchanged
        mins_reg <= mins_reg;
    end
end

// Implementation Step 5: Implement the third always block for hours
always @(posedge CLK or posedge RST) begin
    // Implementation Step 5: Check if the reset signal is active (RST) and set the hours value (Hours) to 0
    if (RST) begin
        hours_reg <= 6'd0;
    end else if (secs_reg == 6'd59 && mins_reg == 6'd59 && hours_reg == 6'd23) begin
        // Implementation Step 5: If the hours, minutes, and seconds values are all at their maximum (23, 59, and 59 respectively), wrap around and set the hours value to 0
        hours_reg <= 6'd0;
    end else if (secs_reg == 6'd59 && mins_reg == 6'd59) begin
        // Implementation Step 5: If the minutes and seconds values are both 59, increment the hours value by 1
        hours_reg <= hours_reg + 1'd1;
    end else begin
        // Implementation Step 5: Otherwise, keep the hours value unchanged
        hours_reg <= hours_reg;
    end
end

// Implementation Step 6: Assign the output ports
always @(posedge CLK or posedge RST) begin
    // Implementation Step 6: Assign the values of the registers Secs, Mins, and Hours to the output ports Secs, Mins, and Hours respectively
    Secs <= secs_reg;
    Mins <= mins_reg;
    Hours <= hours_reg;
end

endmodule