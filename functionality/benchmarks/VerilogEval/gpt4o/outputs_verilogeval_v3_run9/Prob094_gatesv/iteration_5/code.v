module TopModule (
    input [3:0] in,
    output reg [3:0] out_both,
    output reg [3:0] out_any,
    output reg [3:0] out_different
);

// Step 2: Logic for out_both
always @(*) begin
    out_both[0] = in[0] & in[1]; // Check in[0] and in[1]
    out_both[1] = in[1] & in[2]; // Check in[1] and in[2]
    out_both[2] = in[2] & in[3]; // Check in[2] and in[3]
    out_both[3] = 1'b0;          // out_both[3] is not needed, set to 0
end

// Step 3: Logic for out_any
always @(*) begin
    out_any[0] = 1'b0;           // out_any[0] is not needed, set to 0
    out_any[1] = in[1] | in[0]; // Check in[1] or in[0]
    out_any[2] = in[2] | in[1]; // Check in[2] or in[1]
    out_any[3] = in[3] | in[2]; // Check in[3] or in[2]
end

// Step 4: Logic for out_different
always @(*) begin
    // Ensure correct wrap-around logic for in[0] and in[3]
    out_different[0] = in[0] ^ in[3]; // Properly implements wrap-around condition
    out_different[1] = in[1] ^ in[0]; // Check if in[1] is different from in[0]
    out_different[2] = in[2] ^ in[1]; // Check if in[2] is different from in[1]
    out_different[3] = in[3] ^ in[2]; // Check if in[3] is different from in[2]
end

endmodule