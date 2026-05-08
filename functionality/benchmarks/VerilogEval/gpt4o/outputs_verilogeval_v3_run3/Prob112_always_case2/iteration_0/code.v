module TopModule (
    input [3:0] in,  // 4-bit input
    output reg [1:0] pos  // 2-bit output representing position
);

// Step 2: Combinational Logic for Priority Encoding
always @(*) begin
    // Step 4: Default Condition - If no bits are set, output is zero
    pos = 2'b00;  // Default output

    // Step 3: Logic Implementation
    if (in[3]) begin
        pos = 2'b11;  // Bit 3 is set
    end else if (in[2]) begin
        pos = 2'b10;  // Bit 2 is set
    end else if (in[1]) begin
        pos = 2'b01;  // Bit 1 is set
    end else if (in[0]) begin
        pos = 2'b00;  // Bit 0 is set
    end
end

endmodule