// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

// Step 2: Design the Counter Logic
reg [3:0] hour_counter; // 4 bits (2 BCD digits) to count from 01 to 12
reg [5:0] minute_counter; // 6 bits (2 BCD digits) to count from 00 to 59
reg [5:0] second_counter; // 6 bits (2 BCD digits) to count from 00 to 59

// Step 3: Implement the Reset Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Fix 1: Reset hour counter to 12 (12:00:00 AM) when reset is asserted
        hour_counter <= 4'd12;
        // Fix 2: Reset minute counter to 00
        minute_counter <= 6'd0;
        // Fix 3: Reset second counter to 00
        second_counter <= 6'd0;
        // Fix 4: Reset PM indicator to 0 (AM)
        pm <= 1'b0;
    end else if (ena) begin
        // Increment second counter
        if (second_counter == 6'd59) begin
            second_counter <= 6'd0;
            // Increment minute counter
            if (minute_counter == 6'd59) begin
                minute_counter <= 6'd0;
                // Increment hour counter
                if (hour_counter == 4'd12) begin
                    hour_counter <= 4'd1;
                    // Reset minute and second counters to 0
                    minute_counter <= 6'd0;
                    second_counter <= 6'd0;
                end else begin
                    hour_counter <= hour_counter + 1;
                end
            end else begin
                minute_counter <= minute_counter + 1;
            end
        end else begin
            second_counter <= second_counter + 1;
        end
    end
end

// Step 4: Implement the PM Indicator Logic
always @(posedge clk) begin
    if (hour_counter >= 4'd12) begin
        // Fix 5: Set PM indicator to 1 (PM) when hour counter is greater than or equal to 12
        pm <= 1'b1;
    end else begin
        // Fix 6: Set PM indicator to 0 (AM) when hour counter is less than 12
        pm <= 1'b0;
    end
end

// Step 5: Implement the Output Logic
always @(posedge clk) begin
    // Fix 7: Correctly handle 12-hour format for hour counter
    if (hour_counter == 4'd0) begin
        hh <= {4'd1, 2'd0}; // Set hour to 12 when hour counter is 0
    end else begin
        hh <= {4'd0, hour_counter}; // Set hour to hour counter value
    end
    // Fix 8: Assign minute counter value to output port
    mm <= {2'd0, minute_counter};
    // Fix 9: Assign second counter value to output port
    ss <= {2'd0, second_counter};
end

endmodule