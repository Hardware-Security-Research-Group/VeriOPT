module TopModule(
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 1: Declare the module TopModule with the specified interface
// (already done in the module declaration above)

// Step 2: Define the internal registers and wires
reg [3:0] counter; // 4-bit register to store the counter value

// Step 3: Implement the reset logic
always @(posedge clk) begin
    // Step 3: Reset the counter to 0 when the reset input is high
    if (reset) begin
        counter <= 4'b0000; // reset counter to 0
    end else begin
        // Step 4: Implement the counter logic
        // Increment the counter by 1 on each positive edge of the clock
        counter <= counter + 1'b1;
        // Ensure the counter wraps around to 0 after reaching 15
        if (counter == 4'd15) begin
            counter <= 4'b0000;
        end
    end
end

// Step 5: Assign the output q
always @(*) begin
    // Assign the current counter value to the output q
    q <= counter;
end

endmodule