// Step 1: Define the module interface
module TopModule(
    input clk, 
    input resetn, 
    input [1:0] byteena, 
    input [15:0] d, 
    output [15:0] q
);

// Step 2: Declare the internal registers
reg [15:0] internal_registers;

// Step 3: Implement the synchronous reset logic
// Use the resetn signal to reset the internal registers on the positive edge of clk
always @(posedge clk or negedge resetn) begin
    // Implementation step 3: Reset the internal registers when resetn is low
    if (!resetn) begin
        internal_registers <= 16'd0;
    end else begin
        // Implementation step 4: Implement the byte-enable logic
        if (byteena[1]) begin
            // Implementation step 4a: Write to the upper byte (d[15:8]) when byteena[1] is high
            internal_registers[15:8] <= d[15:8];
        end
        if (byteena[0]) begin
            // Implementation step 4b: Write to the lower byte (d[7:0]) when byteena[0] is high
            internal_registers[7:0] <= d[7:0];
        end
    end
end

// Step 5: Implement the D flip-flop logic
// Use the clk signal to trigger the D flip-flops on the positive edge
// Connect the d input to the D input of the D flip-flops
// Connect the q output to the Q output of the D flip-flops
// Implementation step 5: Assign the output q to the internal registers
assign q = internal_registers;

endmodule