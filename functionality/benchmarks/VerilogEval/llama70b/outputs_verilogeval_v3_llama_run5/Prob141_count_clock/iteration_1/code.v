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
        pm_ind <= 0; // Reset the AM/PM indicator
        hours <= 1; // Reset the hours counter to 1 (12 in decimal)
        minutes <= 0; // Reset the minutes counter to 0
        seconds <= 0; // Reset the seconds counter to 0
    end else if (ena) begin
        // Increment the seconds counter
        if (seconds == 59) begin
            seconds <= 0; // Reset the seconds counter to 0
            // Increment the minutes counter
            if (minutes == 59) begin
                minutes <= 0; // Reset the minutes counter to 0
                // Increment the hours counter
                if (hours == 12) begin
                    hours <= 1; // Reset the hours counter to 1 (12 in decimal)
                    pm_ind <= ~pm_ind; // Toggle the AM/PM indicator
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
    if (hours == 12) begin
        hh <= 8'h12; // 12 in BCD
    end else if (hours == 1) begin
        hh <= 8'h01; // 1 in BCD
    end else if (hours == 2) begin
        hh <= 8'h02; // 2 in BCD
    end else if (hours == 3) begin
        hh <= 8'h03; // 3 in BCD
    end else if (hours == 4) begin
        hh <= 8'h04; // 4 in BCD
    end else if (hours == 5) begin
        hh <= 8'h05; // 5 in BCD
    end else if (hours == 6) begin
        hh <= 8'h06; // 6 in BCD
    end else if (hours == 7) begin
        hh <= 8'h07; // 7 in BCD
    end else if (hours == 8) begin
        hh <= 8'h08; // 8 in BCD
    end else if (hours == 9) begin
        hh <= 8'h09; // 9 in BCD
    end else if (hours == 10) begin
        hh <= 8'h10; // 10 in BCD
    end else if (hours == 11) begin
        hh <= 8'h11; // 11 in BCD
    end else begin
        hh <= 8'h12; // 12 in BCD
    end
    mm <= minutes; // Output the minutes in BCD
    ss <= seconds; // Output the seconds in BCD
end

endmodule