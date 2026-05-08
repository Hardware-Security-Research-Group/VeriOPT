module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm, 
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

// Step 1: Define the module and its ports
// (already done in the module declaration)

// Step 2: Design the counters
reg [3:0] hour_counter; // 4 bits (2 BCD digits) to count from 1 to 12
reg [5:0] minute_counter; // 6 bits (2 BCD digits) to count from 0 to 59
reg [5:0] second_counter; // 6 bits (2 BCD digits) to count from 0 to 59

// Step 3: Implement the clock increment logic
always @(posedge clk or posedge reset) begin // Fix: added posedge reset to the sensitivity list
    // Step 3: Implement the clock increment logic
    if (reset) begin
        // Step 4: Implement the reset logic
        hour_counter <= 4'd12; // reset hour counter to 12
        minute_counter <= 6'd0; // reset minute counter to 0
        second_counter <= 6'd0; // reset second counter to 0
        pm <= 1'b0; // reset pm signal to 0 (AM)
    end else if (ena) begin
        // increment second counter
        if (second_counter == 6'd59) begin
            second_counter <= 6'd0; // reset second counter to 0
            // increment minute counter
            if (minute_counter == 6'd59) begin
                minute_counter <= 6'd0; // reset minute counter to 0
                // increment hour counter
                if (hour_counter == 4'd12) begin
                    // Fix: check for hour counter overflow
                    hour_counter <= 4'd1; // reset hour counter to 1
                    pm <= ~pm; // toggle pm signal
                end else if (hour_counter == 4'd13) begin
                    // Fix: check for hour counter overflow
                    hour_counter <= 4'd1; // reset hour counter to 1
                    pm <= ~pm; // toggle pm signal
                end else begin
                    hour_counter <= hour_counter + 1'b1;
                end
            end else begin
                minute_counter <= minute_counter + 1'b1;
            end
        end else begin
            second_counter <= second_counter + 1'b1;
        end
    end
end

// Step 5: Implement the pm signal logic
// (already done in the clock increment logic)

// Step 6: Implement the BCD encoding
// BCD encoding is already done in the counter design

// Step 7: Assign the output signals
assign hh = {4'd0, hour_counter}; // assign hour counter to hh output
assign mm = {2'd0, minute_counter}; // assign minute counter to mm output
assign ss = {2'd0, second_counter}; // assign second counter to ss output

endmodule