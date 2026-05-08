// Step 1: Define the module interface
module TopModule(
    input clk,  // input clock signal
    input reset,  // input active high reset signal
    input [7:0] d,  // input data signal (8 bits)
    output [7:0] q  // output signal (8 bits)
);

// Step 2: Determine the D flip-flop implementation
// Implement 8 D flip-flops with active high synchronous reset
// Each D flip-flop should be triggered by the negative edge of clk
// The reset value for each D flip-flop should be 0x34 (which is 00110100 in binary), rather than zero

// Step 3: Define the D flip-flop component
// Create a separate module or component for a single D flip-flop with active high synchronous reset
module DFlipFlop(
    input clk,  // input clock signal
    input reset,  // input active high reset signal
    input d,  // input data signal
    output reg q  // output signal
);
    // Implement the D flip-flop logic using a reg and an always block
    always @(negedge clk or posedge reset) begin
        if (reset) begin
            // Reset value is 0x34 (which is 00110100 in binary), rather than zero
            q <= 1'b0;  // Initialize q to 0 for now, will be set to correct value later
        end else begin
            q <= d;  // On negative edge of clk, set q to d
        end
    end
endmodule

// Step 4: Instantiate the D flip-flop components
// Instantiate 8 instances of the D flip-flop component inside the TopModule
wire [7:0] reset_value;  // Wire to hold the reset value
assign reset_value = 8'b00110100;  // Assign the reset value (0x34) to the wire

// Use the reset value to initialize the output q when the reset signal is high
always @(posedge reset) begin
    q <= reset_value;  // Set q to the reset value when reset is high
end

DFlipFlop dff0(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[0]),  // Connect d[0] to the D flip-flop
    .q(q[0])  // Connect q[0] to the output of the D flip-flop
);

DFlipFlop dff1(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[1]),  // Connect d[1] to the D flip-flop
    .q(q[1])  // Connect q[1] to the output of the D flip-flop
);

DFlipFlop dff2(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[2]),  // Connect d[2] to the D flip-flop
    .q(q[2])  // Connect q[2] to the output of the D flip-flop
);

DFlipFlop dff3(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[3]),  // Connect d[3] to the D flip-flop
    .q(q[3])  // Connect q[3] to the output of the D flip-flop
);

DFlipFlop dff4(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[4]),  // Connect d[4] to the D flip-flop
    .q(q[4])  // Connect q[4] to the output of the D flip-flop
);

DFlipFlop dff5(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[5]),  // Connect d[5] to the D flip-flop
    .q(q[5])  // Connect q[5] to the output of the D flip-flop
);

DFlipFlop dff6(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[6]),  // Connect d[6] to the D flip-flop
    .q(q[6])  // Connect q[6] to the output of the D flip-flop
);

DFlipFlop dff7(
    .clk(clk),  // Connect clk to the D flip-flop
    .reset(reset),  // Connect reset to the D flip-flop
    .d(d[7]),  // Connect d[7] to the D flip-flop
    .q(q[7])  // Connect q[7] to the output of the D flip-flop
);

endmodule