// Define the D flip-flop component at the top level
// Fix: Moved the DFlipFlop module outside of the TopModule
module DFlipFlop(
    input clk,  // input clock signal
    input reset,  // input active high reset signal
    input d,  // input data signal
    input reset_value,  // input reset value
    output reg q  // output signal
);
    // Implement the D flip-flop logic using a reg and an always block
    always @(negedge clk or posedge reset) begin
        if (reset) begin
            // Reset value is used to initialize q
            q <= reset_value;  
        end else begin
            q <= d;  // On negative edge of clk, set q to d
        end
    end
endmodule

// Define the TopModule
module TopModule(
    input clk,  // input clock signal
    input reset,  // input active high reset signal
    input [7:0] d,  // input data signal (8 bits)
    output [7:0] q  // output signal (8 bits)
);

// Define the reset value
reg [7:0] reset_value;  // Register to hold the reset value
// Fix: Initialize the reset value to 0x34
always @(posedge reset) begin
    reset_value <= 8'b00110100;  // Assign the reset value (0x34) to the register
end

// Instantiate 8 instances of the D flip-flop component
DFlipFlop dff0(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[0]),  // Connect d[0] to the D flip-flop
    .reset_value(reset_value[0]),  // Connect reset_value[0] to the D flip-flop
    .q(q[0])  // Connect q[0] to the output of the D flip-flop
);

DFlipFlop dff1(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[1]),  // Connect d[1] to the D flip-flop
    .reset_value(reset_value[1]),  // Connect reset_value[1] to the D flip-flop
    .q(q[1])  // Connect q[1] to the output of the D flip-flop
);

DFlipFlop dff2(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[2]),  // Connect d[2] to the D flip-flop
    .reset_value(reset_value[2]),  // Connect reset_value[2] to the D flip-flop
    .q(q[2])  // Connect q[2] to the output of the D flip-flop
);

DFlipFlop dff3(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[3]),  // Connect d[3] to the D flip-flop
    .reset_value(reset_value[3]),  // Connect reset_value[3] to the D flip-flop
    .q(q[3])  // Connect q[3] to the output of the D flip-flop
);

DFlipFlop dff4(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[4]),  // Connect d[4] to the D flip-flop
    .reset_value(reset_value[4]),  // Connect reset_value[4] to the D flip-flop
    .q(q[4])  // Connect q[4] to the output of the D flip-flop
);

DFlipFlop dff5(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[5]),  // Connect d[5] to the D flip-flop
    .reset_value(reset_value[5]),  // Connect reset_value[5] to the D flip-flop
    .q(q[5])  // Connect q[5] to the output of the D flip-flop
);

DFlipFlop dff6(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[6]),  // Connect d[6] to the D flip-flop
    .reset_value(reset_value[6]),  // Connect reset_value[6] to the D flip-flop
    .q(q[6])  // Connect q[6] to the output of the D flip-flop
);

DFlipFlop dff7(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[7]),  // Connect d[7] to the D flip-flop
    .reset_value(reset_value[7]),  // Connect reset_value[7] to the D flip-flop
    .q(q[7])  // Connect q[7] to the output of the D flip-flop
);

endmodule