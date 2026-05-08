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
    if (reset) begin // Reset logic has higher priority than enable logic
        // Step 3a: Reset hour counter to 01 (12:00 AM)
        hour_counter <= 4'd1;
        // Step 3b: Reset minute counter to 00
        minute_counter <= 6'd0;
        // Step 3c: Reset second counter to 00
        second_counter <= 6'd0;
    end else if (ena) begin
        // Step 3d: Increment second counter
        if (second_counter == 6'd59) begin
            second_counter <= 6'd0;
            // Step 3e: Increment minute counter
            if (minute_counter == 6'd59) begin
                minute_counter <= 6'd0;
                // Step 3f: Increment hour counter
                if (hour_counter == 4'd12) begin
                    hour_counter <= 4'd1;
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
assign pm = (hour_counter >= 4'd12); // Assert PM indicator when hour counter is in the range of 12 to 23 (PM)

// Step 5: Implement the BCD Encoding Logic
// No explicit BCD encoding needed, as the counters already store BCD values

// Step 6: Implement the Output Logic
assign hh = {4'd0, hour_counter}; // Assign hour counter value to output port
assign mm = {2'd0, minute_counter}; // Assign minute counter value to output port
assign ss = {2'd0, second_counter}; // Assign second counter value to output port

endmodule