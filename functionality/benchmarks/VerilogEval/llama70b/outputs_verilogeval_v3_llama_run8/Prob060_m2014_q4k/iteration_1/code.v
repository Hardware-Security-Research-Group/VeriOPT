// Step 1: Define the module interface
module TopModule(
    input  clk, // clock signal
    input  resetn, // active-low synchronous reset signal
    input  in, // input signal
    output out // output signal
);

// Step 2: Determine the number of D flops and their connections
reg [3:0] d_ff = 4'd0; // 4 D flops, initialize to 0

// Step 3: Implement the D flops with synchronous reset
// Step 4: Connect the clock and reset signals to the D flops
always @(posedge clk) begin
    // Step 3: Implement the synchronous reset
    if (!resetn) begin
        // Reset all D flops to        d_ff <= 4'd0; // Fix: Use synchronous reset
    end else begin
        // Shift the values through the flops
        d_ff <= d_ff[2];
        d_ff <= d_ff[1];
        d_ff <= d_ff[0];
        d_ff <= in;
    end
end

// Step 5: Write the Verilog code to implement the shift register
// Assign the output of the last D flop to the output port
assign out = d_ff[3];

endmodule