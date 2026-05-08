module calendar(
    input CLK,
    input RST,
    output reg [5:0] Hours,
    output reg [5:0] Mins,
    output reg [5:0] Secs
);

// Implementation Step 1: Module Declaration
// The module calendar is declared with input ports CLK and RST, and output ports Hours, Mins, and Secs.

// Implementation Step 2: Reg Declaration
// Declare registers Secs, Mins, and Hours to store the current seconds, minutes, and hours.
reg [5:0] secs_reg;  // register to store seconds
reg [5:0] mins_reg;  // register to store minutes
reg [5:0] hours_reg; // register to store hours

// Implementation Step 3: Always Block for Seconds
// Create an always block that triggers on the positive edge of CLK or the positive edge of RST.
always @(posedge CLK or posedge RST) begin
    // Implementation Step 3a: Reset Seconds
    // Check if the reset signal RST is active. If yes, set Secs to 0.
    if (RST) begin
        secs_reg <= 6'd0;
    end else if (secs_reg == 6'd59) begin
        // Implementation Step 3b: Wrap Around Seconds
        // If Secs is 59, wrap it around to 0.
        secs_reg <= 6'd0;
    end else begin
        // Implementation Step 3c: Increment Seconds
        // Otherwise, increment Secs by 1.
        secs_reg <= secs_reg + 1'd1;
    end
end

// Implementation Step 4: Always Block for Minutes
// Create another always block that triggers on the positive edge of CLK or the positive edge of RST.
always @(posedge CLK or posedge RST) begin
    // Implementation Step 4a: Reset Minutes
    // Check if the reset signal RST is active. If yes, set Mins to 0.
    if (RST) begin
        mins_reg <= 6'd0;
    end else if (mins_reg == 6'd59 && secs_reg == 6'd59) begin
        // Implementation Step 4b: Wrap Around Minutes
        // If both Mins and Secs are 59, wrap Mins around to 0.
        mins_reg <= 6'd0;
    end else if (secs_reg == 6'd59) begin
        // Implementation Step 4c: Increment Minutes
        // If Secs is 59, increment Mins by 1.
        mins_reg <= mins_reg + 1'd1;
    end else begin
        // Implementation Step 4d: Keep Minutes Unchanged
        // Otherwise, keep Mins unchanged.
        mins_reg <= mins_reg;
    end
end

// Implementation Step 5: Always Block for Hours
// Create another always block that triggers on the positive edge of CLK or the positive edge of RST.
always @(posedge CLK or posedge RST) begin
    // Implementation Step 5a: Reset Hours
    // Check if the reset signal RST is active. If yes, set Hours to 0.
    if (RST) begin
        hours_reg <= 6'd0;
    end else if (hours_reg == 6'd23 && mins_reg == 6'd59 && secs_reg == 6'd59) begin
        // Implementation Step 5b: Wrap Around Hours
        // If Hours, Mins, and Secs are all at their maximum (23, 59, and 59 respectively), wrap Hours around to 0.
        hours_reg <= 6'd0;
    end else if (mins_reg == 6'd59 && secs_reg == 6'd59) begin
        // Implementation Step 5c: Increment Hours
        // If both Mins and Secs are 59, increment Hours by 1.
        hours_reg <= hours_reg + 1'd1;
    end else begin
        // Implementation Step 5d: Keep Hours Unchanged
        // Otherwise, keep Hours unchanged.
        hours_reg <= hours_reg;
    end
end

// Implementation Step 6: Output Assignment
// Assign the values of Hours, Mins, and Secs to the output ports.
always @(*) begin
    Hours = hours_reg;
    Mins = mins_reg;
    Secs = secs_reg;
end

endmodule