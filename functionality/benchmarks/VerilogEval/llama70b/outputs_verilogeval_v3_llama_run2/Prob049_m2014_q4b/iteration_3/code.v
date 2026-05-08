module TopModule(
    input  clk,
    input  ar,
    input  d,
    output reg q
);

// step1: Declare the module TopModule with the specified input and output ports.
// This step is already accomplished by the module declaration above.

// step2: Implement the D flip-flop logic using an always block.
// Fix: Use a separate always block that is sensitive to the positive edge of the clock signal.
always @(posedge clk) begin
    // step3: Inside the always block, implement the D flip-flop logic for the positive edge of the clock signal.
    if (ar) begin
        // step4: Update the output signal (q) with the data input (d) when the clock signal is high and the asynchronous reset is inactive.
        // Fix: Use a non-blocking assignment to update q.
        q <= d; // Update q with the data input (d) on the positive edge of the clock signal.
    end
end

// step5: Implement the asynchronous reset logic.
// Fix: Use a separate always block that is sensitive to any change in the asynchronous reset signal (ar).
always @(*) begin
    // step6: Reset the output signal (q) to 0 when the asynchronous reset (ar) is active (0).
    // Fix: Use a blocking assignment to reset q immediately.
    if (!ar) begin
        q = 1'b0; // Reset q to 0 when the asynchronous reset (ar) is active (0).
    end
end

endmodule