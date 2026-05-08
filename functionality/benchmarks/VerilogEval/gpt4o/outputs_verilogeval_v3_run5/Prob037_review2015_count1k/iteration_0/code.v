module TopModule (
    input clk,         // Clock signal
    input reset,       // Active high synchronous reset
    output [9:0] q     // 10-bit output for the counter value
);

// Step 2: Declare a 10-bit register 'counter'
// This register will hold the current count value.
reg [9:0] counter; 

// Step 3: Implement the always block
// The always block should be sensitive to the positive edge of 'clk'.
always @(posedge clk) begin
    // Step 4: Implement the reset logic
    // If 'reset' is high, set 'counter' to 0.
    if (reset) begin
        counter <= 10'b0;
    end else begin
        // Step 5: Implement the counting logic
        // If 'reset' is not active, increment the 'counter'.
        // If 'counter' reaches 999, reset it back to 0 to create a period of 1000 cycles.
        if (counter == 999) begin
            counter <= 10'b0;
        end else begin
            counter <= counter + 1;
        end
    end
end

// Step 6: Assign the counter value to the output 'q'
// Connect the current value of the 'counter' to the output 'q'.
assign q = counter;

endmodule