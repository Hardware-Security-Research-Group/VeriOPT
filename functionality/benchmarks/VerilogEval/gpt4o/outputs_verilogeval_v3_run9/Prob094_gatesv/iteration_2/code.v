module TopModule (
    input [3:0] in,
    output reg [3:0] out_both,
    output reg [3:0] out_any,
    output reg [3:0] out_different
);

// Step 2: Logic for out_both
// 2a. Initialize the out_both vector to all zeros
initial out_both = 4'b0000;

// 2b. Calculate out_both[i] for i = 0 to 2
always @(*) begin
    out_both[0] = in[0] & in[1]; // Check in[0] and in[1]
    out_both[1] = in[1] & in[2]; // Check in[1] and in[2]
    out_both[2] = in[2] & in[3]; // Check in[2] and in[3]
    // out_both[3] is not needed
end

// Step 3: Logic for out_any
// 3a. Initialize the out_any vector to all zeros
initial out_any = 4'b0000;

// 3b. Calculate out_any[i] for i = 1 to 3
always @(*) begin
    // out_any[0] is not needed
    out_any[1] = in[1] | in[0]; // Check in[1] or in[0]
    out_any[2] = in[2] | in[1]; // Check in[2] or in[1]
    out_any[3] = in[3] | in[2]; // Check in[3] or in[2]
end

// Step 4: Logic for out_different
// 4a. Initialize the out_different vector to all zeros
initial out_different = 4'b0000;

// 4b. Calculate out_different[i] for i = 0 to 3
always @(*) begin
    // Fix: Ensure correct wrap-around logic for in[0] and in[3]
    out_different[0] = in[0] ^ in[3]; // Properly implements wrap-around condition
    // Ensure XOR logic correctly reflects the difference
    out_different[1] = in[1] ^ in[0]; // Check if in[1] is different from in[0]
    out_different[2] = in[2] ^ in[1]; // Check if in[2] is different from in[1]
    out_different[3] = in[3] ^ in[2]; // Check if in[3] is different from in[2]
end

endmodule