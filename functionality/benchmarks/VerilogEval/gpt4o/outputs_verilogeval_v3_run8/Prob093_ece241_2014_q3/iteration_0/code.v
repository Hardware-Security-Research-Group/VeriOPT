module TopModule (
    input c,
    input d,
    output [3:0] mux_in
);

// Step 1: Implement logic for mux_in[0]
// Given K-map: mux_in[0] is 1 for cd = 01, 11, 10
// This is implemented using 2-to-1 mux logic
assign mux_in[0] = (~c & d) | (c & ~d) | (c & d);

// Step 2: Implement logic for mux_in[1]
// Given K-map: mux_in[1] is always 0
// Direct assignment as it doesn't depend on c or d
assign mux_in[1] = 1'b0;

// Step 3: Implement logic for mux_in[2]
// Given K-map: mux_in[2] is 1 for cd = 11, 10
// This can be simplified to just c
assign mux_in[2] = c;

// Step 4: Implement logic for mux_in[3]
// Given K-map: mux_in[3] is 1 for cd = 00, 11, 10
// Utilize 2-to-1 mux logic to implement this
assign mux_in[3] = (~c & ~d) | (c & ~d) | (c & d);

endmodule