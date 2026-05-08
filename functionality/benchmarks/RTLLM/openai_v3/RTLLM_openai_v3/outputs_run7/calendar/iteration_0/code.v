module calendar(
    input CLK,        // Clock input
    input RST,        // Active high reset signal
    output reg [5:0] Hours, // 6-bit output representing the current hours
    output reg [5:0] Mins,  // 6-bit output representing the current minutes
    output reg [5:0] Secs   // 6-bit output representing the current seconds
);

    // Step 2: Seconds Counter Logic
    always @(posedge CLK or posedge RST) begin
        // Substep 2a: Reset condition for seconds
        if (RST) begin
            Secs <= 6'd0;  // Set Secs to 0
        end
        // Substep 2b: Wrap around condition for seconds
        else if (Secs == 6'd59) begin
            Secs <= 6'd0;  // Reset Secs to 0 when it reaches 59
        end
        // Substep 2c: Normal increment for seconds
        else begin
            Secs <= Secs + 6'd1;  // Increment Secs by 1
        end
    end

    // Step 3: Minutes Counter Logic
    always @(posedge CLK or posedge RST) begin
        // Substep 3a: Reset condition for minutes
        if (RST) begin
            Mins <= 6'd0;  // Set Mins to 0
        end
        // Substep 3b: Wrap around condition for minutes
        else if (Mins == 6'd59 && Secs == 6'd59) begin
            Mins <= 6'd0;  // Reset Mins to 0 when it reaches 59 and Secs is also 59
        end
        // Substep 3c: Increment condition for minutes
        else if (Secs == 6'd59) begin
            Mins <= Mins + 6'd1;  // Increment Mins by 1 when Secs is 59
        end
    end

    // Step 4: Hours Counter Logic
    always @(posedge CLK or posedge RST) begin
        // Substep 4a: Reset condition for hours
        if (RST) begin
            Hours <= 6'd0;  // Set Hours to 0
        end
        // Substep 4b: Wrap around condition for hours
        else if (Hours == 6'd23 && Mins == 6'd59 && Secs == 6'd59) begin
            Hours <= 6'd0;  // Reset Hours to 0 when Hours, Mins, and Secs are all at their max values
        end
        // Substep 4c: Increment condition for hours
        else if (Mins == 6'd59 && Secs == 6'd59) begin
            Hours <= Hours + 6'd1;  // Increment Hours by 1 when Mins and Secs are both 59
        end
    end

endmodule