// Define a 2-to-1 multiplexer module
module mux2to1(
    input a,
    input b,
    input sel,
    output out
);
    assign out = sel ? b : a;
endmodule

// Step 1: Define the module TopModule with the required inputs and outputs
module TopModule(
    input c,
    input d,
    output [3:0] mux_in
);

// Step 2: Determine the logic required for each bit of mux_in based on the Karnaugh map
// mux_in[0] (ab = 00): c when d is 0, 0 when d is 1
// mux_in[1] (ab = 01): always 0
// mux_in[2] (ab = 11): c when d is 1, 0 when d is 0
// mux_in[3] (ab = 10): always c

// Step 3: Implement the logic using 2-to-1 multiplexers
// mux_in[0] = c when d is 0, 0 when d is 1
// Step 4: Implement the logic for mux_in[0] using a 2-to-1 multiplexer
// Fix: Use a 2-to-1 multiplexer to implement the logic for mux_in[0]
mux2to1 mux0(
    .a(c), // input a of the multiplexer
    .b(1'b0), // input b of the multiplexer
    .sel(d), // select input of the multiplexer
    .out(mux_in[0]) // output of the multiplexer
); // Implementing the logic for mux_in[0] using a 2-to-1 multiplexer

// Step 5: Implement the logic for mux_in[1]
// mux_in[1] = always 0
// Fix: Use a 2-to-1 multiplexer to implement the logic for mux_in[1]
// Since mux_in[1] is always 0, we can use a 2-to-1 multiplexer with both inputs as 0
mux2to1 mux1(
    .a(1'b0), // input a of the multiplexer
    .b(1'b0), // input b of the multiplexer
    .sel(d), // select input of the multiplexer
    .out(mux_in[1]) // output of the multiplexer
); // Implementing the logic for mux_in[1] using a 2-to-1 multiplexer

// Step 6: Implement the logic for mux_in[2]
// mux_in[2] = c when d is 1, 0 when d is 0
// Fix: Use a 2-to-1 multiplexer to implement the logic for mux_in[2]
mux2to1 mux2(
    .a(1'b0), // input a of the multiplexer
    .b(c), // input b of the multiplexer
    .sel(d), // select input of the multiplexer
    .out(mux_in[2]) // output of the multiplexer
); // Implementing the logic for mux_in[2] using a 2-to-1 multiplexer

// Step 7: Implement the logic for mux_in[3]
// mux_in[3] = always c
// Fix: Use a 2-to-1 multiplexer to implement the logic for mux_in[3]
// Since mux_in[3] is always c, we can use a 2-to-1 multiplexer with both inputs as c
mux2to1 mux3(
    .a(c), // input a of the multiplexer
    .b(c), // input b of the multiplexer
    .sel(d), // select input of the multiplexer
    .out(mux_in[3]) // output of the multiplexer
); // Implementing the logic for mux_in[3] using a 2-to-1 multiplexer

endmodule