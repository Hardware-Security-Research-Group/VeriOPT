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

// Step 3: Implement the Reset Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Fix 1: Reset hour counter to 12 (12:00:00 AM) when reset is asserted
        hour_counter <= 4'd12; // Changed from 4'd1 to 4'd12
        // Reset minute counter to 00
        minute_counter <= 6'd0;
        // Reset second counter to 00
        second_counter <= 6'd0;
    end else if (ena) begin
        // Increment second counter
        if (second_counter == 6'd59) begin
            second_counter <= 6'd0;
            // Increment minute counter
            if (minute_counter == 6'd59) begin
                minute_counter <= 6'd0;
                // Increment hour counter
                if (hour_counter == 4'd12) begin
                    hour_counter <= 4'd1; // Wrap around to 1 after 12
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
// Fix 2: Correctly determine PM indicator based on hour value
assign pm = (hour_counter >= 4'd7 && hour_counter <= 4'd12); // Changed to correctly determine PM

// Step 5: Implement the Output Logic
// Fix 3: Correctly assign hour value to output port
assign hh = {4'd0, (hour_counter == 4'd0) ? 4'd12 : hour_counter}; // Changed to correctly handle 12-hour format
assign mm = {2'd0, minute_counter}; // Assign minute counter value to output port
assign ss = {2'd0, second_counter}; // Assign second counter value to output port

endmodule