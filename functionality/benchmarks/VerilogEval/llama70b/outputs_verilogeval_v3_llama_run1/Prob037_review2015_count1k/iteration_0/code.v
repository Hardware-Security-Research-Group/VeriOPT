module TopModule(
    input  clk,
    input  reset,
    output [9:0] q
);

// Step 1: Define the Module Interface
// Define the input and output ports as specified
// input  clk: clock signal
// input  reset: reset signal (active high)
// output [9:0] q: 10-bit output signal representing the counter value

// Step 2: Determine the Counter Requirements
// The counter should count from 0 to 999, inclusive, with a period of 1000 cycles
// The counter should be reset to 0 when the reset input is high

// Step 3: Choose a Counter Implementation
// Since the counter needs to count up to 999, a 10-bit counter is required (2^10 = 1024, which is greater than 999)
// The counter can be implemented using a simple binary counter with a reset input
reg [9:0] counter; // 10-bit register to store the counter value

// Step 4: Implement the Counter Logic
// Create a 10-bit register to store the counter value
// Implement the counter logic to increment the counter value on each positive edge of the clock
always @(posedge clk) begin
    // Step 4: Implement the counter logic
    if (reset) begin // reset condition
        // Step 6: Handle the Reset Condition
        counter <= 10'd0; // reset the counter value to 0
    end else if (counter == 10'd999) begin
        counter <= 10'd0; // wrap around to 0 after reaching 999
    end else begin
        counter <= counter + 1; // increment the counter value
    end
end

// Step 5: Assign the Counter Value to the Output
// Assign the counter value to the output q signal
assign q = counter;

endmodule