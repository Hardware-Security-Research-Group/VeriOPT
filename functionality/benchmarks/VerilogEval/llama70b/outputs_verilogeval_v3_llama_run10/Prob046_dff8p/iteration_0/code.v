// Step 1: Define the module interface
module TopModule(
    input clk, 
    input reset, 
    input [7:0] d, 
    output [7:0] q
);

// Step 2: Determine the D flip-flop characteristics
// The D flip-flops should have an active high synchronous reset.
// The D flip-flops should be reset to 0x34 (52 in decimal) rather than zero.
// All DFFs should be triggered by the negative edge of clk.

// Step 3: Design the D flip-flop module
// Create a D flip-flop module that meets the specified characteristics.
module dff(
    input clk, 
    input reset, 
    input d, 
    output reg q
);
    // The D flip-flops should have an active high synchronous reset.
    // The D flip-flops should be reset to 0x34 (52 in decimal) rather than zero.
    // All DFFs should be triggered by the negative edge of clk.
    always @(negedge clk or posedge reset) begin
        if(reset) begin
            // Reset the D flip-flop to 1
            q <= 1'b1;
        end else begin
            // Update the D flip-flop on the negative edge of clk
            q <= d;
        end
    end
endmodule

// Step 4: Instantiate 8 D flip-flops
// Instantiate 8 instances of the D flip-flop module inside the TopModule.
wire [7:0] reset_val;
assign reset_val = 8'h34;
reg [7:0] temp_q;
always @(posedge reset) begin
    temp_q <= reset_val;
end
always @(negedge clk) begin
    q <= temp_q;
end
dff dff0(
    .clk(clk), 
    .reset(reset), 
    .d(d[0]), 
    .q(temp_q[0])
);
dff dff1(
    .clk(clk), 
    .reset(reset), 
    .d(d[1]), 
    .q(temp_q[1])
);
dff dff2(
    .clk(clk), 
    .reset(reset), 
    .d(d[2]), 
    .q(temp_q[2])
);
dff dff3(
    .clk(clk), 
    .reset(reset), 
    .d(d[3]), 
    .q(temp_q[3])
);
dff dff4(
    .clk(clk), 
    .reset(reset), 
    .d(d[4]), 
    .q(temp_q[4])
);
dff dff5(
    .clk(clk), 
    .reset(reset), 
    .d(d[5]), 
    .q(temp_q[5])
);
dff dff6(
    .clk(clk), 
    .reset(reset), 
    .d(d[6]), 
    .q(temp_q[6])
);
dff dff7(
    .clk(clk), 
    .reset(reset), 
    .d(d[7]), 
    .q(temp_q[7])
);

// Step 5: Connect the D flip-flops to the module interface
// Connect the input clk and reset signals to all 8 D flip-flops.
// Connect the input d signal to the corresponding D input of each D flip-flop.
// Connect the output q signal from each D flip-flop to the corresponding bit of the output q.

// Step 6: Implement the reset logic
// Implement the logic to reset the D flip-flops to 0x34 when the reset signal is high.
// This is already implemented in the dff module and the always block above.

endmodule