module TopModule (
    input wire clk,      // Input clock signal
    input wire reset,    // Active high reset signal
    input wire [7:0] d,  // 8-bit input data
    output reg [7:0] q   // 8-bit output data
);

// Step 2: Register Declaration
// Declare register 'q' to hold the output values of the D flip-flops
// This register will store the state of each D flip-flop

// Step 3: Always Block for D Flip-Flops
// Implement an always block triggered on the positive edge of 'clk'
always @(posedge clk) begin
    // Implement synchronous reset
    if (reset) begin
        // If 'reset' is high, set 'q' to zero
        q <= 8'b0;
    end else begin
        // Otherwise, assign input 'd' to register 'q'
        q <= d;
    end
end

// Step 4: Port Connections
// Ensure 'd' and 'q' are correctly connected to the D flip-flops
// This is implicitly handled by the always block and register declaration

endmodule