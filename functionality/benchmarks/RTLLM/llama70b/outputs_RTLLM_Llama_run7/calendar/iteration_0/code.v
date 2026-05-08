// Step 1: Define the module and its ports
module calendar(
    input CLK,
    input RST,
    output [5:0] Hours,
    output [5:0] Mins,
    output [5:0] Secs
);

// Step 2: Initialize the internal registers
reg [5:0] Secs_reg; // Register to store the current seconds value
reg [5:0] Mins_reg; // Register to store the current minutes value
reg [5:0] Hours_reg; // Register to store the current hours value

// Step 3: Implement the first always block for seconds
always @(posedge CLK or posedge RST) begin
    // Step 3a: Check if the reset signal is active and set the seconds value to 0
    if (RST) begin
        Secs_reg <= 6'd0; // Reset the seconds value to 0
    end else if (Secs_reg == 6'd59) begin
        // Step 3b: If the seconds value is 59, wrap around and set the seconds value to 0
        Secs_reg <= 6'd0; // Wrap around the seconds value
    end else begin
        // Step 3c: Otherwise, increment the seconds value by 1
        Secs_reg <= Secs_reg + 1'd1; // Increment the seconds value
    end
end

// Step 4: Implement the second always block for minutes
always @(posedge CLK or posedge RST) begin
    // Step 4a: Check if the reset signal is active and set the minutes value to 0
    if (RST) begin
        Mins_reg <= 6'd0; // Reset the minutes value to 0
    end else if (Mins_reg == 6'd59 && Secs_reg == 6'd59) begin
        // Step 4b: If both the minutes and seconds values are 59, wrap around and set the minutes value to 0
        Mins_reg <= 6'd0; // Wrap around the minutes value
    end else if (Secs_reg == 6'd59) begin
        // Step 4c: If the seconds value is 59, increment the minutes value by 1
        Mins_reg <= Mins_reg + 1'd1; // Increment the minutes value
    end else begin
        // Step 4d: Otherwise, keep the minutes value unchanged
        Mins_reg <= Mins_reg; // Keep the minutes value unchanged
    end
end

// Step 5: Implement the third always block for hours
always @(posedge CLK or posedge RST) begin
    // Step 5a: Check if the reset signal is active and set the hours value to 0
    if (RST) begin
        Hours_reg <= 6'd0; // Reset the hours value to 0
    end else if (Hours_reg == 6'd23 && Mins_reg == 6'd59 && Secs_reg == 6'd59) begin
        // Step 5b: If the hours, minutes, and seconds values are all at their maximum, wrap around and set the hours value to 0
        Hours_reg <= 6'd0; // Wrap around the hours value
    end else if (Mins_reg == 6'd59 && Secs_reg == 6'd59) begin
        // Step 5c: If the minutes and seconds values are both 59, increment the hours value by 1
        Hours_reg <= Hours_reg + 1'd1; // Increment the hours value
    end else begin
        // Step 5d: Otherwise, keep the hours value unchanged
        Hours_reg <= Hours_reg; // Keep the hours value unchanged
    end
end

// Step 6: Assign the internal registers to the output ports
assign Hours = Hours_reg; // Assign the hours value to the output port
assign Mins = Mins_reg; // Assign the minutes value to the output port
assign Secs = Secs_reg; // Assign the seconds value to the output port

endmodule