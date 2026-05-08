// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input reset,
    input ena,
    output pm,
    output [7:0] hh,
    output [7:0] mm,
    output [7:0] ss
);

// Step 2: Define the internal signals and registers
reg [3:0] hours;
reg [5:0] minutes;
reg [5:0] seconds;
reg am_pm;

// Step 3: Implement the reset logic
always @(posedge clk or posedge reset) begin
    // Step 3a: Check if the reset signal is active high
    if (reset) begin
        // Step 3b: If the reset signal is active high, reset the counters and the AM/PM indicator to their initial values
        hours <= 0;
        minutes <= 0;
        seconds <= 0;
        am_pm <= 0;
    end
end

// Step 4: Implement the enable logic
reg [31:0] counter;
always @(posedge clk) begin
    // Step 4a: Check if the enable signal (ena) is active
    if (ena) begin
        // Step 4b: If the enable signal is active, increment the counters
        counter <= counter + 1;
        if (counter == 100000000) begin
            counter <= 0;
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
        end
    end
end

// Step 7: Assign the output signals
always @(*) begin
    // Step 7a: Assign the values of the internal signals to the output ports (hh, mm, ss, pm)
    pm <= am_pm;
    hh <= {4'b0000, hours};
    mm <= {4'b0000, minutes};
    ss <= {4'b0000, seconds};
end

endmodule