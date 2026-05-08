module TopModule(
    input  clk,
    input  reset,
    output [3:0] q
);

// Step 1: Declare the module TopModule with the specified interface
// The module has been declared with the required ports

// Step 2: Declare the internal registers and wires
reg [3:0] counter; // 4-bit register to store the current counter value
reg [3:0] next_counter; // 4-bit register to store the next counter value

// Step 3: Implement the reset logic
// When the reset signal is high, the counter should be reset to 0
always @(posedge clk) begin
    // Step 3a: Implement the reset logic using an if statement
    if (reset) begin
        // Step 3b: Reset the counter to 0 when the reset signal is high
        counter <= 4'd0;
    end else begin
        // Step 4: Implement the counter logic
        // The counter should increment by 1 on each positive edge of the clock
        // The counter should wrap around to 0 when it reaches 15
        if (counter == 4'd15) begin
            // Step 4b: Wrap the counter around to 0 when it reaches 15
            counter <= 4'd0;
        end else begin
            // Step 4a: Implement the counter logic using an increment operation
            counter <= counter + 1'd1;
        end
    end
end

// Step 5: Assign the output q
// The output q should be assigned the current counter value
assign q = counter;

// Step 6: Implement the sequential logic
// All sequential logic should be triggered on the positive edge of the clock
// This has been achieved using an always block with a posedge clk sensitivity list
// (above in Step 3)

endmodule