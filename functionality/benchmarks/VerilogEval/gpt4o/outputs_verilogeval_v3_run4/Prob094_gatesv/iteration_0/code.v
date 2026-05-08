module TopModule(
    input  [3:0] in,
    output [3:0] out_both,
    output [3:0] out_any,
    output [3:0] out_different
);

// Step 2: Calculate out_both
// Goal: Determine if both the current bit and the bit to its left are '1'

// Step 2.1: out_both[3] is set to 0 because in[3] has no left neighbor
assign out_both[3] = 1'b0;

// Step 2.2: out_both[2] is in[2] AND in[3]
assign out_both[2] = in[2] & in[3];

// Step 2.3: out_both[1] is in[1] AND in[2]
assign out_both[1] = in[1] & in[2];

// Step 2.4: out_both[0] is in[0] AND in[1]
assign out_both[0] = in[0] & in[1];

// Step 3: Calculate out_any
// Goal: Determine if either the current bit or the bit to its right is '1'

// Step 3.1: out_any[0] is set to 0 because in[0] has no right neighbor
assign out_any[0] = 1'b0;

// Step 3.2: out_any[1] is in[1] OR in[0]
assign out_any[1] = in[1] | in[0];

// Step 3.3: out_any[2] is in[2] OR in[1]
assign out_any[2] = in[2] | in[1];

// Step 3.4: out_any[3] is in[3] OR in[2]
assign out_any[3] = in[3] | in[2];

// Step 4: Calculate out_different
// Goal: Determine if the current bit is different from the bit to its left

// Step 4.1: out_different[3] compares in[3] with in[0] (wrap-around)
assign out_different[3] = in[3] ^ in[0];

// Step 4.2: out_different[2] compares in[2] with in[3]
assign out_different[2] = in[2] ^ in[3];

// Step 4.3: out_different[1] compares in[1] with in[2]
assign out_different[1] = in[1] ^ in[2];

// Step 4.4: out_different[0] compares in[0] with in[1]
assign out_different[0] = in[0] ^ in[1];

endmodule