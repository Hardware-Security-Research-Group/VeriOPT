`timescale 1ns/1ns

module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm, // Fix: Declared pm as reg instead of wire
    output reg [7:0] hh, // Fix: Declared hh as reg instead of wire
    output reg [7:0] mm, // Fix: Declared mm as reg instead of wire
    output reg [7:0] ss // Fix: Declared ss as reg instead of wire
);

// Step 1: Define the Module and Parameters
parameter clk_freq = 1000000; // Assume 1 MHz clock frequency
parameter reset_priority = 1; // Reset has higher priority than enable

// Step 2: Design the Clock Counter
reg [5:0] seconds; // Counter to keep track of seconds
reg [5:0] minutes; // Counter to keep track of minutes
reg [3:0] hours; // Counter to keep track of hours
reg pm_ind; // Signal to indicate AM/PM mode

// Step 3: Implement the Minutes and Hours Counters
always @(posedge clk) begin
    // Fix: Modified the always block to handle the reset and enable signals properly
    if (reset) begin
        // Reset the clock to 12:00:00 AM
        hours <= 12; // Reset the hours counter to 12
        minutes <= 0; // Reset the minutes counter to 0
        seconds <= 0; // Reset the seconds counter to 0
        pm_ind <= 0; // Reset the AM/PM indicator
    end else if (ena) begin
        // Increment the seconds counter
        if (seconds == 59) begin
            seconds <= 0; // Reset the seconds counter to 0
            // Increment the minutes counter
            if (minutes == 59) begin
                minutes <= 0; // Reset the minutes counter to 0
                // Increment the hours counter
                if (hours == 12) begin
                    hours <= 1; // Reset the hours counter to 1
                    pm_ind <= ~pm_ind; // Toggle the AM/PM indicator
                end else if (hours == 11) begin
                    hours <= 12; // Wrap hours around to 12
                end else begin
                    hours <= hours + 1; // Increment the hours counter
                end
            end else begin
                minutes <= minutes + 1; // Increment the minutes counter
            end
        end else begin
            seconds <= seconds + 1; // Increment the seconds counter
        end
    end
end

// Step 4: Implement the AM/PM Indicator
always @(posedge clk) begin
    if (reset) begin
        pm <= 0; // Reset the AM/PM output
    end else begin
        pm <= pm_ind; // Update the AM/PM output
    end
end

// Step 5: Implement the BCD Encoding
always @(*) begin
    // Fix: Modified the BCD encoding to use the correct values
    if (hours < 10) begin
        hh <= {4'h0, hours}; // Correct BCD encoding for hh
    end else begin
        hh <= {1'b1, hours - 10}; // Correct BCD encoding for hh
    end
    if (minutes < 10) begin
        mm <= {4'h0, minutes}; // Correct BCD encoding for mm
    end else begin
        mm <= {1'b1, minutes - 10}; // Correct BCD encoding for mm
    end
    if (seconds < 10) begin
        ss <= {4'h0, seconds}; // Correct BCD encoding for ss
    end else begin
        ss <= {1'b1, seconds - 10}; // Correct BCD encoding for ss
    end
end

endmodule