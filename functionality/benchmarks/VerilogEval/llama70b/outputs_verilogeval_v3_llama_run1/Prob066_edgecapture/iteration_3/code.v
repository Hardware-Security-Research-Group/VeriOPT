module TopModule(
    input  clk,
    input  reset,
    input  [31:0] in,
    output [31:0] out
);

// Step 1: Reset Logic
// a. Declare the reset signal and set out_reg to 0 in the reset condition.
// b. Set prev_in to 0 in the reset condition.
reg [31:0] out_reg;
reg [31:0] prev_in;
reg [31:0] out_reg_prev; // Fix: Added a new register to store the previous value of out_reg

always @(posedge clk or posedge reset) begin
    // Step 1: Reset Logic
    if (reset) begin
        out_reg <= 32'd0; // a. Set out_reg to 0 in the reset condition.
        prev_in <= 32'd0; // b. Set prev_in to 0 in the reset condition.
        out_reg_prev <= 32'd0; // Fix: Reset out_reg_prev to 0 in the reset condition.
    end else begin
        // Step 2: Input Capture Logic
        // a. Capture the current value of in in prev_in in each clock cycle.
        prev_in <= in;
        
        // Step 2: Input Capture Logic
        // b. Compare each bit of prev_in with the corresponding bit of in.
        // c. Set the corresponding bit in out_reg to 1 if a bit in prev_in is 1 and the corresponding bit in in is 0.
        // Fix: Keep the previously set bits in out_reg until the reset signal is asserted.
        out_reg_prev <= out_reg; // Fix: Store the previous value of out_reg in out_reg_prev.
        for (int i = 0; i < 32; i++) begin
            if (prev_in[i] == 1 && in[i] == 0) begin
                // Set the bit in out_reg to 1 if the condition is met.
                out_reg[i] <= 1'b1;
            end else if (out_reg_prev[i] == 1) begin
                // Fix: Keep the bit in out_reg set to 1 if it was previously set.
                out_reg[i] <= 1'b1;
            end else begin
                // Reset the bit in out_reg to 0 if the condition is not met and the bit was not previously set.
                out_reg[i] <= 1'b0;
            end
        end
    end
end

// Step 3: Output Assignment
// a. Assign the value of out_reg to the output out.
assign out = out_reg;

// Step 4: Sequential Logic
// a. Trigger all sequential logic on the positive edge of the clock clk.
// This is already handled by the always block above.

endmodule