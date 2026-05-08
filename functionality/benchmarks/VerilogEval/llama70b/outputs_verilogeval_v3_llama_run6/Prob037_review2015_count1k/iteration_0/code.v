// Step 1: Declare the module and its ports
module TopModule(
    input clk, 
    input reset, 
    output reg [9:0] q
);

// Step 2: Determine the counter's width and range
// The counter needs to count from 0 to 999, inclusive, which requires a 10-bit binary number

// Step 3: Design the counter logic
// Decide on the type of counter to implement (e.g., binary up-counter)
// Determine how to handle the reset condition: when reset is high, the counter should reset to 0

// Step 4: Implement the counter using Verilog
reg [9:0] counter; // Step 4: Use a reg declaration to define a 10-bit register to hold the counter value
always @(posedge clk) begin // Step 4: Use an always block to describe the sequential logic of the counter
    if (reset) begin // Step 4: Within the always block, use an if statement to handle the reset condition
        counter <= 10'd0; // Step 4: Use a non-blocking assignment (<=) to update the counter value on each positive edge of the clock
    end else if (counter == 10'd999) begin // Step 6: Verify the counter's period
        counter <= 10'd0; // Step 4: Use a non-blocking assignment (<=) to update the counter value on each positive edge of the clock
    end else begin
        counter <= counter + 1; // Step 4: Use a non-blocking assignment (<=) to update the counter value on each positive edge of the clock
    end
end

// Step 5: Implement the output logic
// Assign the counter value to the output port q
assign q = counter; // Step 5: Ensure that the output is updated correctly based on the counter value

endmodule