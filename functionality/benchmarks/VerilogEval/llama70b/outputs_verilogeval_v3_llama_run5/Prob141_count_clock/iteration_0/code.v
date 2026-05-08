`timescale 1ns/1ns

module TopModule(
    input clk,
    input reset,
    input ena,
    output pm,
    output [7:0] hh,
    output [7:0] mm,
    output [7:0] ss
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
    // Step 3: Implement the seconds counter
    if (reset) begin
        seconds <= 0;
    end else if (ena) begin
        if (seconds == 59) begin
            seconds <= 0;
            // Step 3: Implement the minutes counter
            if (minutes == 59) begin
                minutes <= 0;
                // Step 3: Implement the hours counter
                if (hours == 12) begin
                    hours <= 1;
                end else begin
                    hours <= hours + 1;
                end
            end else begin
                minutes <= minutes + 1;
            end
        end else begin
            seconds <= seconds + 1;
        end
    end
end

// Step 4: Implement the AM/PM Indicator
always @(posedge clk) begin
    if (reset) begin
        pm_ind <= 0;
    end else if (hours == 12) begin
        pm_ind <= ~pm_ind;
    end
end

// Step 5: Implement the BCD Encoding
always @(*) begin
    // Step 5: Convert seconds to BCD
    ss <= {4'd0, seconds};
    // Step 5: Convert minutes to BCD
    mm <= {4'd0, minutes};
    // Step 5: Convert hours to BCD
    if (pm_ind) begin
        hh <= {4'd0, hours};
    end else begin
        hh <= {4'd0, hours + 12};
    end
end

// Step 6: Handle Reset and Enable Signals
always @(posedge clk) begin
    // Step 6: Ensure reset has higher priority than enable
    if (reset) begin
        pm <= 0;
    end else begin
        pm <= pm_ind;
    end
end

endmodule