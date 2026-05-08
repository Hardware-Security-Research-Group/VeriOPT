`timescale 1ns/1ns

// Module Declaration
module calendar(
    input CLK,        // Clock input
    input RST,        // Active high reset signal
    output reg [5:0] Hours, // 6-bit output representing the current hours
    output reg [5:0] Mins,  // 6-bit output representing the current minutes
    output reg [5:0] Secs   // 6-bit output representing the current seconds
);

    // Step 2: Implement the Seconds Counter
    always @(posedge CLK or posedge RST) begin
        if (RST) begin
            // Reset Condition: Set Secs to 0
            Secs <= 6'd0;
        end else begin
            // Normal Operation
            if (Secs == 6'd59) begin
                // Wrap around to 0 when Secs reaches 59
                Secs <= 6'd0;
            end else begin
                // Increment Secs by 1
                Secs <= Secs + 6'd1;
            end
        end
    end

    // Step 3: Implement the Minutes Counter
    always @(posedge CLK or posedge RST) begin
        if (RST) begin
            // Reset Condition: Set Mins to 0
            Mins <= 6'd0;
        end else begin
            // Normal Operation
            if (Secs == 6'd59) begin
                if (Mins == 6'd59) begin
                    // Wrap around to 0 when both Secs and Mins reach 59
                    Mins <= 6'd0;
                end else begin
                    // Increment Mins by 1 when Secs is 59
                    Mins <= Mins + 6'd1;
                end
            end
        end
    end

    // Step 4: Implement the Hours Counter
    always @(posedge CLK or posedge RST) begin
        if (RST) begin
            // Reset Condition: Set Hours to 0
            Hours <= 6'd0;
        end else begin
            // Normal Operation
            if (Secs == 6'd59 && Mins == 6'd59) begin
                if (Hours == 6'd23) begin
                    // Wrap around to 0 when Hours, Mins, and Secs reach max
                    Hours <= 6'd0;
                end else begin
                    // Increment Hours by 1 when both Secs and Mins are 59
                    Hours <= Hours + 6'd1;
                end
            end
        end
    end

endmodule