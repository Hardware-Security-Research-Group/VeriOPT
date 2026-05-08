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
always @(posedge clk) begin
    // Check if the asynchronous reset is inactive (ar == 1) before updating the output signal (q).
    if (ar) begin
        // step4: Implement the D flip-flop logic for the positive edge of the clock signal.
        // Update the output signal (q) with the data input (d) when the clock signal is high and the asynchronous reset is inactive.
        q <= d;
    end
end

// step5: Implement the asynchronous reset logic.
// Use a separate always block to reset the output signal (q) to 0 when the asynchronous reset (ar) is active (0).
always @(ar) begin
    // step6: Reset the output signal (q) to 0 when the asynchronous reset (ar) is active (0).
    if (!ar) begin
        // Reset the output signal (q) to 0 when the asynchronous reset (ar) is active (0).
        q <= 1'b0;
    end
end

endmodule