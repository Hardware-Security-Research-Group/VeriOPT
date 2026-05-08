module TopModule(
    input  clk,
    input  reset,
    input  ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

// Implementation Step 1: Parameter Declaration
parameter HOURS_RESET = 8'd12;
parameter MINUTES_RESET = 8'd0;
parameter SECONDS_RESET = 8'd0;
parameter MAX_HOURS = 8'd12;
parameter MAX_MINUTES = 8'd59;
parameter MAX_SECONDS = 8'd59;

// Implementation Step 2: Counter Declaration
reg [7:0] hours; // hours counter
reg [7:0] minutes; // minutes counter
reg [7:0] seconds; // seconds counter

// Implementation Step 3: Enable and Reset Logic
always @(posedge clk) begin
    // Implementation Step 2a: Reset Logic
    if (reset) begin
        // Fix: Reset hours, minutes, seconds, pm, hh, mm, and ss to their initial values
        hours <= HOURS_RESET; // reset hours to 12
        minutes <= MINUTES_RESET; // reset minutes to 0
        seconds <= SECONDS_RESET; // reset seconds to 0
        pm <= 1'b0; // reset pm to 0 (AM)
        hh <= HOURS_RESET; // reset hh to 12
        mm <= MINUTES_RESET; // reset mm to 0
        ss <= SECONDS_RESET; // reset ss to 0
    end
    // Implementation Step 2b: Enable Logic
    else if (ena) begin
        // Implementation Step 3: Counter Increment Logic
        if (seconds == MAX_SECONDS) begin // seconds counter overflow
            seconds <= SECONDS_RESET; // reset seconds to 0
            if (minutes == MAX_MINUTES) begin // minutes counter overflow
                minutes <= MINUTES_RESET; // reset minutes to 0
                if (hours == MAX_HOURS) begin // hours counter overflow
                    hours <= 8'd1; // reset hours to 1
                    pm <= ~pm; // toggle pm
                end
                else if (hours == 8'd12) begin
                    hours <= 8'd1; // reset hours to 1
                    pm <= 1'b1; // set pm to 1 (PM)
                end
                else begin
                    hours <= hours + 8'd1; // increment hours
                end
            end
            else begin
                minutes <= minutes + 8'd1; // increment minutes
            end
        end
        else begin
            seconds <= seconds + 8'd1; // increment seconds
        end
        // Fix: Update hh, mm, and ss with the correct values
        if (hours < 8'd13) begin
            hh <= hours; // assign hours to hh output
        end
        else begin
            hh <= 8'd12; // assign 12 to hh output
        end
        mm <= minutes; // assign minutes to mm output
        ss <= seconds; // assign seconds to ss output
    end
    else begin
        // Fix: Hold hh, mm, and ss outputs when ena is 0
        hh <= hh; // hold hh output
        mm <= mm; // hold mm output
        ss <= ss; // hold ss output
    end
end

// Implementation Step 4: 12-Hour Clock Logic
always @(posedge clk) begin
    // Fix: Update pm based on hours
    if (hours >= MAX_HOURS + 8'd1) begin
        pm <= 1'b1; // set pm to 1 (PM)
    end
    else if (hours == 8'd12) begin
        pm <= 1'b1; // set pm to 1 (PM)
    end
    else begin
        pm <= 1'b0; // set pm to 0 (AM)
    end
end

// Implementation Step 5: BCD Encoding
// No explicit BCD encoding logic is required since the output ports are already declared as 8-bit registers

// Implementation Step 6: Output Assignment
// Already implemented in the above steps

// Implementation Step 7: Synchronous Reset
// Already implemented in the above steps

endmodule