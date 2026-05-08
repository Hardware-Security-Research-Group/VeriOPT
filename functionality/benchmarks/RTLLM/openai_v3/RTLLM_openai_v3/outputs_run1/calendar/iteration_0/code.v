module calendar(
    input CLK,          // Input clock signal
    input RST,          // Active high reset signal
    output reg [5:0] Hours, // 6-bit output for hours
    output reg [5:0] Mins,  // 6-bit output for minutes
    output reg [5:0] Secs   // 6-bit output for seconds
);

// Step 2: Initialize the registers
// Registers are declared as part of the module's outputs in this case

// Step 3: Implement the seconds counter logic
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // If reset is active, set Secs to 0
        Secs <= 6'd0;
    end else if (Secs == 6'd59) begin
        // If Secs reaches 59, wrap around to 0
        Secs <= 6'd0;
    end else begin
        // Otherwise, increment Secs by 1
        Secs <= Secs + 6'd1;
    end
end

// Step 4: Implement the minutes counter logic
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // If reset is active, set Mins to 0
        Mins <= 6'd0;
    end else if (Secs == 6'd59) begin
        if (Mins == 6'd59) begin
            // If Mins reaches 59 and Secs is 59, wrap around to 0
            Mins <= 6'd0;
        end else begin
            // Otherwise, increment Mins by 1
            Mins <= Mins + 6'd1;
        end
    end
end

// Step 5: Implement the hours counter logic
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // If reset is active, set Hours to 0
        Hours <= 6'd0;
    end else if (Mins == 6'd59 && Secs == 6'd59) begin
        if (Hours == 6'd23) begin
            // If Hours reaches 23 and both Mins and Secs are 59, wrap around to 0
            Hours <= 6'd0;
        end else begin
            // Otherwise, increment Hours by 1
            Hours <= Hours + 6'd1;
        end
    end
end

// Step 6: The values of Secs, Mins, and Hours are directly assigned to outputs

endmodule