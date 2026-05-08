module TopModule(
    input  clk,
    input  resetn,
    input  in,
    output out
);

// Define the D flip-flops as reg type variables
reg dff1, dff2, dff3, dff4;

// Update the D flip-flops only on the positive edge of the clock
always @(posedge clk) begin
    // Implement the reset logic to reset the D flip-flops when resetn is low
    if (~resetn) begin
        // Reset all D flip-flops to 0
        dff1 <= 1'b0;
        dff2 <= 1'b0;
        dff3 <= 1'b0;
        dff4 <= 1'b0;
    end else begin
        // Update the D flip-flops based on the input in and the previous values
        dff1 <= in;
        dff2 <= dff1;
        dff3 <= dff2;
        dff4 <= dff3;
    end
end

// Assign the value of the last D flip-flop (dff4) to the output out
// This is a continuous assignment, no need for an always block
assign out = dff4;

endmodule