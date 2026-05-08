// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm,  
    output reg [7:0] hh,  
    output reg [7:0] mm,  
    output reg [7:0] ss  
);

// Step 2: Define the internal signals and registers
reg [3:0] hours_lower; // 4-bit counter for hours (lower 4 bits of BCD representation)
reg [5:0] minutes; // 6-bit counter for minutes
reg [5:0] seconds; // 6-bit counter for seconds
reg am_pm; // register to keep track of AM/PM
reg [31:0] timer; // timer to increment seconds, minutes, and hours

// Step 3: Implement the reset logic
// Fix: Make reset logic sensitive to positive edge of clock signal and reset signal
always @(posedge clk or posedge reset) begin
    // Step 3a: Check if the reset signal is active high
    if (reset) begin
        // Fix: Reset hours to 12 (which is represented as 0001 0010 in BCD)
        hours_lower <= 4'd12; // Reset hours_lower to 12
        minutes <= 0; // Reset minutes to 0
        seconds <= 0; // Reset seconds to 0
        am_pm <= 0; // Reset am_pm to 0
        timer <= 0; // Reset timer to 0
    end else begin
        if (ena) begin
            // Fix: Increment timer when ena is high
            timer <= timer + 1;
            if (timer == 100000000) begin
                timer <= 0;
                // Step 5: Implement the counters
                if (seconds < 59) begin
                    // Fix: Increment seconds when seconds is less than 59
                    seconds <= seconds + 1;
                end else begin
                    seconds <= 0; // Reset seconds to 0 when seconds reaches 60
                    if (minutes < 59) begin
                        // Fix: Increment minutes when minutes is less than 59
                        minutes <= minutes + 1;
                    end else begin
                        minutes <= 0; // Reset minutes to 0 when minutes reaches 60
                        if (hours_lower < 12) begin
                            // Fix: Increment hours_lower when hours_lower is less than 12
                            hours_lower <= hours_lower + 1;
                        end else begin
                            hours_lower <= 1; // Reset hours_lower to 1 when hours_lower reaches 13
                            // Step 6: Implement the AM/PM logic
                            am_pm <= ~am_pm; // Toggle am_pm when hours_lower reaches 13
                        end
                    end
                end
            end
        end
    end
end

// Step 7: Assign the output signals
// Fix: Assign the values of the internal signals to the output ports (hh, mm, ss, pm)
always @(*) begin
    pm <= am_pm;
    hh <= {4'b0000, hours_lower};
    mm <= {4'b0000, minutes};
    ss <= {4'b0000, seconds};
end

endmodule