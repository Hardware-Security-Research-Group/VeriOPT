// Step 1: Define the module interface and parameters
module TopModule(
    input  clk,
    input  reset,
    input  ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

// Step 2: Design the counter architecture
// We will use 4-bit counters for hours, minutes, and seconds
// We will use BCD format to represent the hours, minutes, and seconds
reg [3:0] hours_counter; // Step 2: hours counter
reg [3:0] minutes_counter; // Step 2: minutes counter
reg [3:0] seconds_counter; // Step 2: seconds counter

// Step 3: Implement the seconds counter
// We will use a 4-bit counter to count from 0 to 59
always @(posedge clk) begin
    // Step 7: Implement the reset logic
    if (reset) begin
        seconds_counter <= 4'd0; // Reset seconds counter to 0
    end else if (ena) begin
        // Step 8: Implement the enable logic
        if (seconds_counter == 4'd59) begin
            seconds_counter <= 4'd0; // Reset seconds counter to 0 when it reaches 59
        end else begin
            seconds_counter <= seconds_counter + 1; // Increment seconds counter
        end
    end
end

// Step 4: Implement the minutes counter
// We will use a 4-bit counter to count from 0 to 59
always @(posedge clk) begin
    // Step 7: Implement the reset logic
    if (reset) begin
        minutes_counter <= 4'd0; // Reset minutes counter to 0
    end else if (ena && seconds_counter == 4'd59) begin
        // Step 8: Implement the enable logic
        if (minutes_counter == 4'd59) begin
            minutes_counter <= 4'd0; // Reset minutes counter to 0 when it reaches 59
        end else begin
            minutes_counter <= minutes_counter + 1; // Increment minutes counter
        end
    end
end

// Step 5: Implement the hours counter
// We will use a 4-bit counter to count from 1 to 12
always @(posedge clk) begin
    // Step 7: Implement the reset logic
    if (reset) begin
        hours_counter <= 4'd1; // Reset hours counter to 1
    end else if (ena && minutes_counter == 4'd59 && seconds_counter == 4'd59) begin
        // Step 8: Implement the enable logic
        if (hours_counter == 4'd12) begin
            hours_counter <= 4'd1; // Reset hours counter to 1 when it reaches 12
        end else begin
            hours_counter <= hours_counter + 1; // Increment hours counter
        end
    end
end

// Step 6: Implement the AM/PM indicator
// We will use a simple logic circuit to determine whether the clock is in AM or PM mode
always @(posedge clk) begin
    // Step 7: Implement the reset logic
    if (reset) begin
        pm <= 1'b0; // Reset AM/PM indicator to AM
    end else if (hours_counter >= 4'd12) begin
        pm <= 1'b1; // Set AM/PM indicator to PM
    end else begin
        pm <= 1'b0; // Set AM/PM indicator to AM
    end
end

// Step 9: Combine the counters and logic
// We will assign the outputs to the corresponding counters
always @(posedge clk) begin
    hh <= hours_counter; // Assign hours counter to output
    mm <= minutes_counter; // Assign minutes counter to output
    ss <= seconds_counter; // Assign seconds counter to output
end

endmodule