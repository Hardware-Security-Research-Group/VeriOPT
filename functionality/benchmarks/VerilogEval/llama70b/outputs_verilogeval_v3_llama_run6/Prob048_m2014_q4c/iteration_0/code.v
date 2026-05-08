// Step 1: Define the module interface
module TopModule(
    input clk,  // input clock signal
    input d,    // input data signal
    input r,    // input reset signal (active high)
    output q     // output signal
);

// Step 2: Determine the D flip-flop behavior
// The D flip-flop should store the input data 'd' on the rising edge of the clock 'clk'.
// The flip-flop should be reset to 0 when the reset signal 'r' is high.
// The output 'q' should reflect the current state of the flip-flop.

// Step 3: Implement the D flip-flop logic
reg q_reg;  // internal register to store the output
assign q = q_reg;  // assign the internal register to the output

// Step 4: Write the Verilog code
always @(posedge clk or posedge r) begin
    // Step 3: Implement the D flip-flop logic
    // If the reset signal 'r' is high, reset the output 'q' to 0.
    if (r) begin
        // Reset the output 'q' to 0
        q_reg <= 1'b0;
    end else begin
        // If the clock 'clk' is rising, update the output 'q' with the input data 'd'.
        q_reg <= d;
    end
end

endmodule