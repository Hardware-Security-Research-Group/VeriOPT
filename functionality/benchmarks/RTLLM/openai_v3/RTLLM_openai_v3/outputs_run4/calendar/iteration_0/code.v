module calendar(
    input CLK,       // Clock input
    input RST,       // Active high reset signal
    output reg [5:0] Hours,  // 6-bit output representing the current hours
    output reg [5:0] Mins,   // 6-bit output representing the current minutes
    output reg [5:0] Secs    // 6-bit output representing the current seconds
);

// Step 1: Module Declaration
// This is already done above with the input and output ports

// Step 2: Register Declaration
// Registers for Secs, Mins, and Hours are declared as outputs and are defined as reg

// Step 3: Seconds Counter
always @(posedge CLK or posedge RST) begin
    // Reset condition for seconds
    if (RST) begin
        Secs <= 6'd0;  // Reset seconds to 0
    end else begin
        // Increment condition for seconds
        if (Secs == 6'd59) begin
            Secs <= 6'd0;  // Wrap around seconds to 0
        end else begin
            Secs <= Secs + 6'd1;  // Increment seconds by 1
        end
    end
end

// Step 4: Minutes Counter
always @(posedge CLK or posedge RST) begin
    // Reset condition for minutes
    if (RST) begin
        Mins <= 6'd0;  // Reset minutes to 0
    end else if (Secs == 6'd59) begin
        // Increment condition for minutes
        if (Mins == 6'd59) begin
            Mins <= 6'd0;  // Wrap around minutes to 0
        end else begin
            Mins <= Mins + 6'd1;  // Increment minutes by 1
        end
    end
end

// Step 5: Hours Counter
always @(posedge CLK or posedge RST) begin
    // Reset condition for hours
    if (RST) begin
        Hours <= 6'd0;  // Reset hours to 0
    end else if (Secs == 6'd59 && Mins == 6'd59) begin
        // Increment condition for hours
        if (Hours == 6'd23) begin
            Hours <= 6'd0;  // Wrap around hours to 0
        end else begin
            Hours <= Hours + 6'd1;  // Increment hours by 1
        end
    end
end

// Step 6: Output Assignments
// The registers Secs, Mins, and Hours are directly assigned to their respective output ports
// This is already done in the output port declaration

endmodule