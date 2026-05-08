module TopModule(
    input c,
    input d,
    output [3:0] mux_in
);

    // Step 1-3: Implement mux_in[0] logic
    // mux_in[0] is '1' when `cd` is `10`, `11`, `01`
    // Use a 2-to-1 multiplexer structure to implement:
    // mux_in[0] = (d & ~c) | (~d & c)
    wire mux0_out1;
    assign mux0_out1 = (d & ~c);
    assign mux_in[0] = mux0_out1 | (~d & c);

    // Step 1-3: Implement mux_in[1] logic
    // mux_in[1] is '1' when `cd` is `00`
    // Use a 2-to-1 multiplexer structure to implement:
    // mux_in[1] = ~c & ~d
    assign mux_in[1] = ~c & ~d;

    // Step 1-3: Implement mux_in[2] logic
    // mux_in[2] is '1' when `cd` is `11` and `10`
    // Use a 2-to-1 multiplexer structure to implement:
    // mux_in[2] = d
    assign mux_in[2] = d;

    // Step 1-3: Implement mux_in[3] logic
    // mux_in[3] is '1' when `cd` is `10`, `11`, and `00`
    // Use a 2-to-1 multiplexer structure to implement:
    // mux_in[3] = (d & ~c) | (~d & ~c)
    assign mux_in[3] = (d & ~c) | (~d & ~c);

endmodule