module calendar (
    input wire CLK,       // Clock input
    input wire RST,       // Active high reset signal
    output reg [5:0] Hours,   // 6-bit output representing the current hours
    output reg [5:0] Mins,    // 6-bit output representing the current minutes
    output reg [5:0] Secs     // 6-bit output representing the current seconds
);

// Step 2: Seconds Counter
// Create an always block for seconds counting
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // Reset condition: set Secs to 0
        Secs <= 6'd0;
    end else if (Secs == 6'd59) begin
        // If Secs is 59, wrap around to 0
        Secs <= 6'd0;
    end else begin
        // Otherwise, increment Secs by 1
        Secs <= Secs + 1;
    end
end

// Step 3: Minutes Counter
// Create an always block for minutes counting
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // Reset condition: set Mins to 0
        Mins <= 6'd0;
    end else if (Secs == 6'd59) begin
        if (Mins == 6'd59) begin
            // If Mins is 59, wrap around to 0
            Mins <= 6'd0;
        end else begin
            // Otherwise, increment Mins by 1
            Mins <= Mins + 1;
        end
    end
end

// Step 4: Hours Counter
// Create an always block for hours counting
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // Reset condition: set Hours to 0
        Hours <= 6'd0;
    end else if (Mins == 6'd59 && Secs == 6'd59) begin
        if (Hours == 6'd23) begin
            // If Hours is 23, wrap around to 0
            Hours <= 6'd0;
        end else begin
            // Otherwise, increment Hours by 1
            Hours <= Hours + 1;
        end
    end
end

endmodule