// Define the D flip-flop module at the top level
module dff(
    input clk,
    input reset,
    input d,
    input reset_value,
    output reg q
);
    // Implement the D flip-flop with active high synchronous reset
    // Fix: Use posedge clk and posedge reset to handle the reset correctly
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Reset the DFF to the specified reset value
            // Fix: Use the reset_value input to reset the DFF
            q <= reset_value;
        end else begin
            q <= d;
        end
    end
endmodule

// Define the TopModule
module TopModule(
    input clk,
    input reset,
    input [7:0] d,
    output [7:0] q
);
    // Define the reset value
    // Fix: Define the reset value as 0x34 (52 in decimal)
    reg [7:0] reset_value;
    always @(*) begin
        reset_value = 8'd52; // 0x34 in decimal
    end

    // Instantiate 8 D flip-flops
    // Fix: Use the corrected dff module
    dff dff0(
        .clk(clk),
        .reset(reset),
        .d(d[0]),
        .reset_value(reset_value[0]),
        .q(q[0])
    );
    dff dff1(
        .clk(clk),
        .reset(reset),
        .d(d[1]),
        .reset_value(reset_value[1]),
        .q(q[1])
    );
    dff dff2(
        .clk(clk),
        .reset(reset),
        .d(d[2]),
        .reset_value(reset_value[2]),
        .q(q[2])
    );
    dff dff3(
        .clk(clk),
        .reset(reset),
        .d(d[3]),
        .reset_value(reset_value[3]),
        .q(q[3])
    );
    dff dff4(
        .clk(clk),
        .reset(reset),
        .d(d[4]),
        .reset_value(reset_value[4]),
        .q(q[4])
    );
    dff dff5(
        .clk(clk),
        .reset(reset),
        .d(d[5]),
        .reset_value(reset_value[5]),
        .q(q[5])
    );
    dff dff6(
        .clk(clk),
        .reset(reset),
        .d(d[6]),
        .reset_value(reset_value[6]),
        .q(q[6])
    );
    dff dff7(
        .clk(clk),
        .reset(reset),
        .d(d[7]),
        .reset_value(reset_value[7]),
        .q(q[7])
    );

endmodule