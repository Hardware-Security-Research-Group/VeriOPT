`timescale 1ns/1ns

// Module Declaration
module calendar (
    input CLK,        // Clock input
    input RST,        // Active high reset signal
    output reg [5:0] Hours, // 6-bit output representing the current hours
    output reg [5:0] Mins,  // 6-bit output representing the current minutes
    output reg [5:0] Secs   // 6-bit output representing the current seconds
);

// Register Declarations
// Secs, Mins, and Hours are declared as 6-bit registers to hold the time values

// Always Block for Seconds
always @(posedge CLK or posedge RST) begin
    // If reset is active, reset the seconds to 0
    if (RST) begin
        Secs <= 6'd0;
    end
    // If seconds reach 59, reset to 0
    else if (Secs == 6'd59) begin
        Secs <= 6'd0;
    end
    // Otherwise, increment seconds by 1
    else begin
        Secs <= Secs + 6'd1;
    end
end

// Always Block for Minutes
always @(posedge CLK or posedge RST) begin
    // If reset is active, reset the minutes to 0
    if (RST) begin
        Mins <= 6'd0;
    end
    // If both minutes and seconds are 59, reset minutes to 0
    else if (Mins == 6'd59 && Secs == 6'd59) begin
        Mins <= 6'd0;
    end
    // If seconds reach 59, increment minutes by 1
    else if (Secs == 6'd59) begin
        Mins <= Mins + 6'd1;
    end
    // Otherwise, keep minutes unchanged
    else begin
        Mins <= Mins;
    end
end

// Always Block for Hours
always @(posedge CLK or posedge RST) begin
    // If reset is active, reset the hours to 0
    if (RST) begin
        Hours <= 6'd0;
    end
    // If hours, minutes, and seconds are at their maximum, reset hours to 0
    else if (Hours == 6'd23 && Mins == 6'd59 && Secs == 6'd59) begin
        Hours <= 6'd0;
    end
    // If both minutes and seconds are 59, increment hours by 1
    else if (Mins == 6'd59 && Secs == 6'd59) begin
        Hours <= Hours + 6'd1;
    end
    // Otherwise, keep hours unchanged
    else begin
        Hours <= Hours;
    end
end

endmodule