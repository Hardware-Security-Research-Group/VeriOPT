// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm,  // Change to reg type
    output reg [7:0] hh,  // Change to reg type
    output reg [7:0] mm,  // Change to reg type
    output reg [7:0] ss  // Change to reg type
);

// Step 2: Define the internal signals and registers
reg [3:0] hours;
reg [5:0] minutes;
reg [5:0] seconds;
reg am_pm;
reg [31:0] timer;

// Step 3: Implement the reset logic
// Fix: Make reset logic sensitive to positive edge of clock signal and reset signal
always @(posedge clk or posedge reset) begin
    // Step 3a: Check if the reset signal is active high
    if (reset) begin
        // Fix: Reset hours to 1 (12:00:00 AM)
        hours <= 1; 
        minutes <= 0;
        seconds <= 0;
        am_pm <= 0;
        timer <= 0;
    end else if (timer == 100000000) begin
        timer <= 0;
        // Step 5: Implement the counters
        if (seconds < 59) begin
            seconds <= seconds + 1;
        end else begin
            seconds <= 0;
            if (minutes < 59) begin
                minutes <= minutes + 1;
            end else begin
                minutes <= 0;
                if (hours < 12) begin
                    hours <= hours + 1;
                end else begin
                    hours <= 1;
                    // Step 6: Implement the AM/PM logic
                    am_pm <= ~am_pm;
                end
            end
        end
    end else if (ena) begin
        timer <= timer + 1;
    end
end

// Step 4: Implement the enable logic
// Fix: Move enable logic inside the always block
// always @(posedge clk) begin
//     // Step 4a: Check if the enable signal (ena) is active
//     if (ena) begin
//         // Step 4b: If the enable signal is active, increment the timer
//         timer <= timer + 1;
//     end
// end

// Step 7: Assign the output signals
always @(*) begin
    // Step 7a: Assign the values of the internal signals to the output ports (hh, mm, ss, pm)
    pm <= am_pm;
    hh <= {4'b0000, hours};
    mm <= {4'b0000, minutes};
    ss <= {4'b0000, seconds};
end

endmodule