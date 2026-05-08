// Step 1: Declare the module and its ports
module calendar(
    input CLK,
    input RST,
    output reg [5:0] Hours,
    output reg [5:0] Mins,
    output reg [5:0] Secs
);

// Step 2: Define the internal registers
// Initialize the internal registers
reg [5:0] Secs_reg = 0;
reg [5:0] Mins_reg = 0;
reg [5:0] Hours_reg = 0;

// Step 3: Implement the seconds update logic
// Create an always block that triggers on the positive edge of the clock signal (posedge CLK) or the positive edge of the reset signal (posedge RST)
always @(posedge CLK or posedge RST) begin
    // Check if the reset signal is active (RST) and set the Secs value to 0
    if (RST) begin
        Secs_reg <= 0;
    end else if (Secs_reg == 59) begin
        // If the Secs value is 59, wrap around and set the Secs value to 0
        Secs_reg <= 0;
    end else begin
        // Otherwise, increment the Secs value by 1
        Secs_reg <= Secs_reg + 1;
    end
end

// Step 4: Implement the minutes update logic
// Create another always block that triggers on the positive edge of the clock signal or the positive edge of the reset signal
always @(posedge CLK or posedge RST) begin
    // Check if the reset signal is active (RST) and set the Mins value to 0
    if (RST) begin
        Mins_reg <= 0;
    end else if (Mins_reg == 59 && Secs_reg == 59) begin
        // If both the Mins and Secs values are 59, wrap around and set the Mins value to 0
        Mins_reg <= 0;
    end else if (Secs_reg == 59) begin
        // If the Secs value is 59, increment the Mins value by 1
        Mins_reg <= Mins_reg + 1;
    end
end

// Step 5: Implement the hours update logic
// Create another always block that triggers on the positive edge of the clock signal or the positive edge of the reset signal
always @(posedge CLK or posedge RST) begin
    // Check if the reset signal is active (RST) and set the Hours value to 0
    if (RST) begin
        Hours_reg <= 0;
    end else if (Hours_reg == 23 && Mins_reg == 59 && Secs_reg == 59) begin
        // If the Hours, Mins, and Secs values are all at their maximum (23, 59, and 59 respectively), wrap around and set the Hours value to 0
        Hours_reg <= 0;
    end else if (Mins_reg == 59 && Secs_reg == 59) begin
        // If the Mins and Secs values are both 59, increment the Hours value by 1
        Hours_reg <= Hours_reg + 1;
    end
end

// Step 6: Assign the output ports
// Assign the values of the internal registers Secs, Mins, and Hours to the output ports Secs, Mins, and Hours
assign Secs = Secs_reg;
assign Mins = Mins_reg;
assign Hours = Hours_reg;

endmodule