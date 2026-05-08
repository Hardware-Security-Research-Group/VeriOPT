module TopModule(
    input c,
    input d,
    output [3:0] mux_in
);

// Step 1: Determine the logic for mux_in[0] (ab = 00)
// Since there is no 'c' or 'd' dependency for ab=00, we directly assign the value from the K-map
assign mux_in[0] = 0;

// Step 2: Determine the logic for mux_in[1] (ab = 01)
// Since there is no 'c' or 'd' dependency for ab=01, we directly assign the value from the K-map
assign mux_in[1] = 0;

// Step 3: Determine the logic for mux_in[2] (ab = 11)
// Based on the K-map, for ab=11, the value depends on 'c' and 'd'
// We use a 2-to-1 multiplexer to implement the logic
// If 'c' is 1, then the value is 'd', otherwise it is 0
assign mux_in[2] = (c) ? d : 0;

// Step 4: Determine the logic for mux_in[3] (ab = 10)
// Based on the K-map, for ab=10, the value depends on 'c' and 'd'
// We use a 2-to-1 multiplexer to implement the logic
// If 'd' is 1, then the value is 'c', otherwise it is 0
assign mux_in[3] = (d) ? c : 0;

endmodule