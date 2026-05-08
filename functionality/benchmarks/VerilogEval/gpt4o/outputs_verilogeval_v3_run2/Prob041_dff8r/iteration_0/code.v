module TopModule (
    input clk,             // Clock signal
    input reset,           // Active high synchronous reset signal
    input [7:0] d,         // 8-bit input data
    output [7:0] q         // 8-bit output data
);

// Step 2: Register Declaration
// Declare an 8-bit register to hold the output of the D flip-flops
reg [7:0] d_ff;

// Step 3: Always Block for D Flip-Flops
// This always block is triggered on the positive edge of the clock
always @(posedge clk) begin
    // Implement synchronous reset logic
    if (reset) begin
        // If reset is high, set all bits of d_ff to zero
        d_ff <= 8'b0;
    end else begin
        // Otherwise, assign the input d to d_ff
        d_ff <= d;
    end
end

// Step 4: Output Assignment
// Assign the value of d_ff to the output q
assign q = d_ff;

endmodule