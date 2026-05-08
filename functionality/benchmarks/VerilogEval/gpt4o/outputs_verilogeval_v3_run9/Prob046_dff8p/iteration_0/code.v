module TopModule (
    input clk,           // Input clock signal
    input reset,         // Active high synchronous reset
    input [7:0] d,       // 8-bit input data
    output reg [7:0] q   // 8-bit output data
);

// Step 1: Declare the module named 'TopModule'
// - Input and output ports are already defined above

// Step 2: Declare Registers
// - 'q' is declared as an 8-bit register for storing output data

// Step 3: Implement D Flip-Flops with Synchronous Reset
// - Use 'always' block sensitive to negative edge of 'clk' and positive 'reset'
always @(negedge clk or posedge reset) begin
    if (reset) begin
        // Reset condition: set q to 0x34 (8'b00110100)
        q <= 8'b00110100;
    end else begin
        // Normal operation: transfer input 'd' to 'q'
        q <= d;
    end
end

// Step 4: Connect Output
// - The 'q' register is directly connected to the output port 'q'

endmodule