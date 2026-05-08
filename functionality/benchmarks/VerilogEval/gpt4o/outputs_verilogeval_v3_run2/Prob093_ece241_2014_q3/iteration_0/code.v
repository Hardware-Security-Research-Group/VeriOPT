// Define the module TopModule as specified
module TopModule (
    input c,
    input d,
    output [3:0] mux_in
);

// Step 1: Implement logic for mux_in[0]
// mux_in[0] corresponds to ab = 00 and is 1 for cd = 10, 11, 01
assign mux_in[0] = (~c & d) | (c & d) | (~c & ~d);

// Step 2: Implement logic for mux_in[1]
// mux_in[1] corresponds to ab = 01 and is always 0
assign mux_in[1] = 1'b0;

// Step 3: Implement logic for mux_in[2]
// mux_in[2] corresponds to ab = 11 and is 1 only for cd = 11
assign mux_in[2] = c & d;

// Step 4: Implement logic for mux_in[3]
// mux_in[3] corresponds to ab = 10 and is 1 for cd = 10, 11, 01
assign mux_in[3] = (c & ~d) | (c & d) | (~c & d);

endmodule