// Step 1: Define the module interface
module TopModule(
    input  clk, // clock signal
    input  resetn, // active-low synchronous reset signal
    input  in, // input signal
    output out // output signal
);

// Step 2: Determine the number of D flops and their connections
reg [3:0] d_ff; // 4 D flops

// Step 3: Implement the D flops with synchronous reset
// Step 4: Connect the clock and reset signals to the D flops
always @(posedge clk or negedge resetn) begin
    // Step 3: Implement the synchronous reset
    if (!resetn) begin
        // Reset all D flops to 0
        d_ff <= 4'd0;
    end else begin
        // Shift the input to the first D flop
        d_ff[0] <= in;
        // Shift the output of each D flop to the next D flop
        d_ff[1] <= d_ff[0];
        d_ff[2] <= d_ff[1];
        d_ff[3] <= d_ff[2];
    end
end

// Step 5: Write the Verilog code to implement the shift register
// Assign the output of the last D flop to the output port
assign out = d_ff[3];

endmodule