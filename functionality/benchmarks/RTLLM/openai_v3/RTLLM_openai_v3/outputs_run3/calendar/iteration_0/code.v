// Verilog Code for Perpetual Calendar

module calendar (
    input CLK,        // Clock input
    input RST,        // Active high reset signal
    output reg [5:0] Hours,  // 6-bit output representing the current hours
    output reg [5:0] Mins,   // 6-bit output representing the current minutes
    output reg [5:0] Secs    // 6-bit output representing the current seconds
);

// Step 2: Define Registers
// Registers are defined for storing seconds, minutes, and hours

// Step 3: Implement Seconds Counter
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // If reset is active, set Secs to 0
        Secs <= 6'd0;
    end else if (Secs == 6'd59) begin
        // If Secs is 59, wrap around to 0
        Secs <= 6'd0;
    end else begin
        // Otherwise, increment Secs by 1
        Secs <= Secs + 1;
    end
end

// Step 4: Implement Minutes Counter
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // If reset is active, set Mins to 0
        Mins <= 6'd0;
    end else if (Secs == 6'd59) begin
        if (Mins == 6'd59) begin
            // If Mins and Secs are both 59, wrap around Mins to 0
            Mins <= 6'd0;
        end else begin
            // If Secs is 59, increment Mins by 1
            Mins <= Mins + 1;
        end
    end
    // If Secs is not 59, keep Mins unchanged
end

// Step 5: Implement Hours Counter
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // If reset is active, set Hours to 0
        Hours <= 6'd0;
    end else if (Mins == 6'd59 && Secs == 6'd59) begin
        if (Hours == 6'd23) begin
            // If Hours, Mins, and Secs are max, wrap around Hours to 0
            Hours <= 6'd0;
        end else begin
            // If Mins and Secs are both 59, increment Hours by 1
            Hours <= Hours + 1;
        end
    end
    // If Mins and Secs are not both 59, keep Hours unchanged
end

// Step 6: Connect Outputs
// The outputs are already connected through the reg declaration

endmodule