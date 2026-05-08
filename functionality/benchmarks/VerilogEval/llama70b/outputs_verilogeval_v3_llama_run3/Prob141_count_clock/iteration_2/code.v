// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input reset,
    input ena,
    output pm,
    output [7:0] hh,
    output [7:0] mm,
    output [7:0] ss
);

// Step 2: Design the Counter Logic
reg [3:0] hour_counter; // 4 bits (2 BCD digits) to count from 01 to 12
reg [5:0] minute_counter; // 6 bits (2 BCD digits) to count from 00 to 59
reg [5:0] second_counter; // 6 bits (2 BCD digits) to count from 00 to 59
reg pm_reg; // Register to store the PM indicator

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
        pm_reg <= 1'b0;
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
                    // Fix 5: Reset minute and second counters to 0 when hour counter wraps around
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
        pm_reg <= 1'b1; // Set PM indicator to 1 (PM)
    end else begin
        pm_reg <= 1'b0; // Set PM indicator to 0 (AM)
    end
end
assign pm = pm_reg; // Assign PM indicator to output port

// Step 5: Implement the Output Logic
assign hh = (hour_counter == 4'd0) ? 4'd12 : hour_counter; // Correctly handle 12-hour format
assign mm = {2'd0, minute_counter}; // Assign minute counter value to output port
assign ss = {2'd0, second_counter}; // Assign second counter value to output port

endmodule