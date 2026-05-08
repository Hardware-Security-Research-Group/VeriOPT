module calendar(
    input CLK,         // Clock input
    input RST,         // Active high reset signal
    output reg [5:0] Hours, // 6-bit output representing the current hours
    output reg [5:0] Mins,  // 6-bit output representing the current minutes
    output reg [5:0] Secs   // 6-bit output representing the current seconds
);

// Step 3: Implement Seconds Logic
// This always block handles the logic for the seconds counter.
// It triggers on the positive edge of the clock or reset.
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // Step 3a: Reset seconds to 0 when RST is active.
        Secs <= 6'd0;
    end else if (Secs == 6'd59) begin
        // Step 3b: Wrap around and reset seconds to 0 when Secs reaches 59.
        Secs <= 6'd0;
    end else begin
        // Step 3c: Increment seconds by 1.
        Secs <= Secs + 1'b1;
    end
end

// Step 4: Implement Minutes Logic
// This always block handles the logic for the minutes counter.
// It triggers on the positive edge of the clock or reset.
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // Step 4a: Reset minutes to 0 when RST is active.
        Mins <= 6'd0;
    end else if (Secs == 6'd59) begin
        if (Mins == 6'd59) begin
            // Step 4b: Wrap around and reset minutes to 0 when both minutes and seconds reach 59.
            Mins <= 6'd0;
        end else begin
            // Step 4c: Increment minutes by 1 if seconds reach 59.
            Mins <= Mins + 1'b1;
        end
    end
end

// Step 5: Implement Hours Logic
// This always block handles the logic for the hours counter.
// It triggers on the positive edge of the clock or reset.
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // Step 5a: Reset hours to 0 when RST is active.
        Hours <= 6'd0;
    end else if (Mins == 6'd59 && Secs == 6'd59) begin
        if (Hours == 6'd23) begin
            // Step 5b: Wrap around and reset hours to 0 when hours, minutes, and seconds reach their max values.
            Hours <= 6'd0;
        end else begin
            // Step 5c: Increment hours by 1 if minutes and seconds reach their max values.
            Hours <= Hours + 1'b1;
        end
    end
end

endmodule