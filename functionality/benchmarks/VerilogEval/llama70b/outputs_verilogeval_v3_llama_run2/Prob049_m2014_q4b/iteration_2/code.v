module TopModule(
    input  clk,
    input  ar,
    input  d,
    output reg q
);

// step1: Declare the module TopModule with the specified input and output ports.
// This step is already accomplished by the module declaration above.

// step2: Implement the D flip-flop logic using an always block.
// step3: Inside the always block, implement the D flip-flop logic for the positive edge of the clock signal.
always @(posedge clk or negedge ar) begin
    // step4: Check if the asynchronous reset is active (ar == 0).
    if (!ar) begin
        // step5: Reset the output signal (q) to 0 when the asynchronous reset (ar) is active (0).
        // Use a blocking assignment to reset q immediately.
        q = 1'b0; // Fix: Use a blocking assignment to reset q immediately.
    end else if (posedge clk) begin
        // step6: Implement the D flip-flop logic for the positive edge of the clock signal.
        // Update the output signal (q) with the data input (d) when the clock signal is high and the asynchronous reset is inactive.
        q <= d; // Update q with the data input (d) on the positive edge of the clock signal.
    end
end

endmodule