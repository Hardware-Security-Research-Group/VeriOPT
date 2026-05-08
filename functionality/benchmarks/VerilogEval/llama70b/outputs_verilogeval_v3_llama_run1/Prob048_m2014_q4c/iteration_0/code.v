module TopModule(
    input clk,
    input d,
    input r,
    output reg q
);

// Step 1: Declare the module TopModule with the given interface
// (already done in the module declaration above)

// Step 2: Determine the type of D flip-flop to implement
// We are implementing a D flip-flop with an active high synchronous reset

// Step 3: Define the behavior of the D flip-flop
// On the rising edge of the clock (clk), the output q should be set to the value of the input d
// If the reset signal (r) is high, the output q should be reset to 0, regardless of the value of d

// Step 4: Implement the D flip-flop using Verilog
always @(posedge clk) begin
    // Step 4: Check for the reset condition
    if (r) begin
        // If reset is high, reset the output q to 0
        q <= 1'b0;
    end else begin
        // If reset is not high, update the output q with the input d
        q <= d;
    end
end

// Step 5: Assign the output q
// (already done in the always block above)

endmodule