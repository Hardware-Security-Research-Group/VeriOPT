module TopModule(
    input clk, 
    input resetn, 
    input in, 
    output reg out
);

// Step 1: Declare the module TopModule with the given interface
// (already done above)

// Step 2: Define the internal signals and registers
reg [3:0] dff_out; // define four D flip-flops
reg [3:0] dff_next; // define the next state of the D flip-flops

// Step 3: Implement the reset logic
// reset is active-low, meaning the DFFs are reset when resetn is 0
// Fix: Use the resetn signal directly in the sequential logic block
always @(posedge clk or negedge resetn) begin
    // Fix: Check for the reset condition on both positive and negative edges of the clock
    if (~resetn) begin
        // Reset the DFFs to 0 when the reset signal is active-low
        dff_out <= 4'd0;
    end else begin
        // Update the DFFs on the positive edge of the clock
        dff_out <= dff_next;
    end
end

// Step 4: Implement the clock edge detection
// detect the positive edge of the clock signal (clk)
// Fix: Not needed, as the reset logic is handled in the sequential logic block

// Step 5: Implement the shift register logic
// connect the DFFs in a shift register configuration
always @(*) begin
    // Fix: Add an explicit check for the reset condition
    if (~resetn) begin
        // Reset the dff_next signal to 0 when the reset signal is active-low
        dff_next <= 4'd0;
    end else begin
        // the first DFF takes the input signal (in)
        dff_next[0] = in;
        // the remaining DFFs take the output of the previous DFF
        dff_next[1] = dff_out[0];
        dff_next[2] = dff_out[1];
        dff_next[3] = dff_out[2];
    end
end

// Step 6: Assign the output signal
// assign the output signal (out) to the output of the last DFF
assign out = dff_out[3];

endmodule