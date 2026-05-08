module TopModule(
    input  clk,
    input  reset,
    input  ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

// Implementation Step 1: Counter Declaration
reg [7:0] hours; // hours counter
reg [7:0] minutes; // minutes counter
reg [7:0] seconds; // seconds counter

// Implementation Step 2: Enable and Reset Logic
always @(posedge clk) begin
    // Implementation Step 2a: Reset Logic
    if (reset) begin
        hours <= 8'd12; // reset hours to 12
        minutes <= 8'd0; // reset minutes to 0
        seconds <= 8'd0; // reset seconds to 0
        pm <= 1'b0; // reset pm to 0 (AM)
    end
    // Implementation Step 2b: Enable Logic
    else if (ena) begin
        // Implementation Step 3: Counter Increment Logic
        if (seconds == 8'd59) begin // seconds counter overflow
            seconds <= 8'd0; // reset seconds to 0
            if (minutes == 8'd59) begin // minutes counter overflow
                minutes <= 8'd0; // reset minutes to 0
                if (hours == 8'd12) begin // hours counter overflow
                    hours <= 8'd1; // reset hours to 1
                    pm <= ~pm; // toggle pm
                end
                else if (hours == 8'd12 + 8'd1) begin
                    hours <= 8'd1; // reset hours to 1
                    pm <= 1'b0; // set pm to 0 (AM)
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
    end
end

// Implementation Step 4: 12-Hour Clock Logic
always @(hours) begin
    if (hours >= 8'd12 + 8'd1) begin
        pm <= 1'b1; // set pm to 1 (PM)
    end
    else begin
        pm <= 1'b0; // set pm to 0 (AM)
    end
end

// Implementation Step 5: BCD Encoding
always @(hours, minutes, seconds) begin
    hh <= hours; // assign hours to hh output
    mm <= minutes; // assign minutes to mm output
    ss <= seconds; // assign seconds to ss output
end

// Implementation Step 6: Output Assignment
// already done in the above step

// Implementation Step 7: Synchronous Reset
// already done in the above step

endmodule