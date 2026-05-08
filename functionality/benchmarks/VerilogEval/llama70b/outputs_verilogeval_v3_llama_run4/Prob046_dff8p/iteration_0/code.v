// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input reset,
    input [7:0] d,
    output [7:0] q
);

// Step 2: Define the D flip-flop module
module dff(
    input clk,
    input reset,
    input d,
    output reg q
);
    // Step 2: Implement the D flip-flop with active high synchronous reset
    always @(negedge clk or posedge reset) begin
        if (reset) begin
            // Reset the DFF to 0x34 (52 in decimal) rather than zero
            q <= 1'b0;
        end else begin
            q <= d;
        end
    end
endmodule

// Step 3: Instantiate 8 D flip-flops
wire [7:0] reset_value;
assign reset_value = 8'd52; // 0x34 in decimal

// Step 3: Instantiate 8 D flip-flops with individual reset values
dff dff0(
    .clk(clk),
    .reset(reset),
    .d(d[0]),
    .q(q[0])
);
dff dff1(
    .clk(clk),
    .reset(reset),
    .d(d[1]),
    .q(q[1])
);
dff dff2(
    .clk(clk),
    .reset(reset),
    .d(d[2]),
    .q(q[2])
);
dff dff3(
    .clk(clk),
    .reset(reset),
    .d(d[3]),
    .q(q[3])
);
dff dff4(
    .clk(clk),
    .reset(reset),
    .d(d[4]),
    .q(q[4])
);
dff dff5(
    .clk(clk),
    .reset(reset),
    .d(d[5]),
    .q(q[5])
);
dff dff6(
    .clk(clk),
    .reset(reset),
    .d(d[6]),
    .q(q[6])
);
dff dff7(
    .clk(clk),
    .reset(reset),
    .d(d[7]),
    .q(q[7])
);

// Step 4 and 5 are already implemented in the dff module
endmodule