// Step 1: Define the module interface
module TopModule(
    input  clk, // clock signal
    input  resetn, // active-low synchronous reset signal
    input  in, // input signal
    output out // output signal
);

// Step 2: Determine the number of D flops and their connections
// Fix: Declare each bit of the d_ff register separately
reg d_ff_0, d_ff_1, d_ff_2, d_ff_3;

// Step 3: Implement the D flops with synchronous reset
// Step 4: Connect the clock and reset signals to the D flops
always @(posedge clk) begin
    // Step 3: Implement the synchronous reset
    if (!resetn) begin
        // Reset all D flops to 0
        // Fix: Assign values to each bit of the d_ff register separately
        d_ff_0 <= 1'b0;
        d_ff_1 <= 1'b0;
        d_ff_2 <= 1'b0;
        d_ff_3 <= 1'b0;
    end else begin
        // Shift the values through the flops
        // Fix: Assign values to each bit of the d_ff register separately
        d_ff_3 <= d_ff_2;
        d_ff_2 <= d_ff_1;
        d_ff_1 <= d_ff_0;
        d_ff_0 <= in;
    end
end

// Step 5: Write the Verilog code to implement the shift register
// Assign the output of the last D flop to the output port
// Fix: Assign the output of the last D flop to the output port
assign out = d_ff_3;

endmodule