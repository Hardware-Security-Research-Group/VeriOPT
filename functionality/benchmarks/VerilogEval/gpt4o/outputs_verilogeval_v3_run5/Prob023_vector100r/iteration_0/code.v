module TopModule (
    input  [99:0] in,  // 100-bit input port
    output [99:0] out  // 100-bit output port
);

// Step 2: Assign Input to Wire
wire [99:0] input_wire;
assign input_wire = in;

// Step 3: Reverse the Bits
reg [99:0] output_reg;
integer i;

always @(*) begin
    // Iterate over each bit of the input
    for (i = 0; i < 100; i = i + 1) begin
        // Assign each bit from input_wire to output_reg in reverse order
        output_reg[i] = input_wire[99 - i];
    end
end

// Step 4: Assign Reversed Bits to Output
assign out = output_reg;

endmodule