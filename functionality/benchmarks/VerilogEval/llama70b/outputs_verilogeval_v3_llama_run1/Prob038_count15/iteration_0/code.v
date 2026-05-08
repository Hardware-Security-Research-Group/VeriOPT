module TopModule(
    input clk, 
    input reset, 
    output [3:0] q
);

// Step 1: Declare the Module and Ports
// The module name is TopModule, and the ports are clk, reset, and q.

// Step 2: Define the Internal Registers
reg [3:0] count; // 4-bit register to hold the count value

// Step 3: Implement the Reset Logic
// On the positive edge of the clk signal, check if the reset signal is high.
// If the reset signal is high, reset the count register to 0.
always @(posedge clk) begin
    // Step 3: Implement the Reset Logic
    if (reset) begin
        count <= 4'd0; // Reset the count to 0
    end else begin
        // Step 4: Implement the Counting Logic
        // On the positive edge of the clk signal, if the reset signal is not high, increment the count register.
        // The count should wrap around to 0 after reaching 15 (since it counts from 0 through 15).
        if (count == 4'd15) begin
            count <= 4'd0; // Wrap around to 0
        end else begin
            count <= count + 4'd1; // Increment the count
        end
    end
end

// Step 5: Assign the Count Value to the Output
// Assign the value of the count register to the output port q.
assign q = count; // Assign the count value to the output

// Step 6: Handle the Sequential Logic
// Ensure that all sequential logic is triggered on the positive edge of the clock signal.
// Use non-blocking assignments (<=) for all sequential logic to avoid race conditions.
// Already handled in the always block above

endmodule