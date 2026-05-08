module calendar(
    input CLK,
    input RST,
    output reg [5:0] Hours,
    output reg [5:0] Mins,
    output reg [5:0] Secs
);

// Step 1: Module Declaration
// Declare the module name as calendar and define the input and output ports

// Step 2: Register Declaration
// Declare 6-bit registers for Hours, Mins, and Secs to store the current values
reg [5:0] hours_reg; // Register to store the hours value
reg [5:0] mins_reg; // Register to store the minutes value
reg [5:0] secs_reg; // Register to store the seconds value

// Step 3: Seconds Update Logic
// Create an always block that triggers on the positive edge of the clock signal or the positive edge of the reset signal
always @(posedge CLK or posedge RST) begin
    // Step 3a: Check if the reset signal is active and set the seconds value to 0
    if (RST) begin
        secs_reg <= 6'd0; // Reset seconds to 0
    end else if (secs_reg == 6'd59) begin
        // Step 3b: If the seconds value is 59, wrap around and set the seconds value to 0
        secs_reg <= 6'd0; // Wrap around seconds
    end else begin
        // Step 3c: Otherwise, increment the seconds value by 1
        secs_reg <= secs_reg + 6'd1; // Increment seconds
    end
end

// Step 4: Minutes Update Logic
// Create another always block that triggers on the positive edge of the clock signal or the positive edge of the reset signal
always @(posedge CLK or posedge RST) begin
    // Step 4a: Check if the reset signal is active and set the minutes value to 0
    if (RST) begin
        mins_reg <= 6'd0; // Reset minutes to 0
    end else if (mins_reg == 6'd59 && secs_reg == 6'd59) begin
        // Step 4b: If both the minutes and seconds values are 59, wrap around and set the minutes value to 0
        mins_reg <= 6'd0; // Wrap around minutes
    end else if (secs_reg == 6'd59) begin
        // Step 4c: If the seconds value is 59, increment the minutes value by 1
        mins_reg <= mins_reg + 6'd1; // Increment minutes
    end else begin
        // Step 4d: Otherwise, keep the minutes value unchanged
        mins_reg <= mins_reg; // Keep minutes unchanged
    end
end

// Step 5: Hours Update Logic
// Create a third always block that triggers on the positive edge of the clock signal or the positive edge of the reset signal
always @(posedge CLK or posedge RST) begin
    // Step 5a: Check if the reset signal is active and set the hours value to 0
    if (RST) begin
        hours_reg <= 6'd0; // Reset hours to 0
    end else if (hours_reg == 6'd23 && mins_reg == 6'd59 && secs_reg == 6'd59) begin
        // Step 5b: If the hours, minutes, and seconds values are all at their maximum, wrap around and set the hours value to 0
        hours_reg <= 6'd0; // Wrap around hours
    end else if (mins_reg == 6'd59 && secs_reg == 6'd59) begin
        // Step 5c: If the minutes and seconds values are both 59, increment the hours value by 1
        hours_reg <= hours_reg + 6'd1; // Increment hours
    end else begin
        // Step 5d: Otherwise, keep the hours value unchanged
        hours_reg <= hours_reg; // Keep hours unchanged
    end
end

// Assign the values of the registers to the output ports
assign Hours = hours_reg;
assign Mins = mins_reg;
assign Secs = secs_reg;

endmodule