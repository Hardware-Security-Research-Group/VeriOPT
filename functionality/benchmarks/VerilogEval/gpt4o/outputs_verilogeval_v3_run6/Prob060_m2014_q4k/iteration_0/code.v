module TopModule(
    input clk,
    input resetn,
    input in,
    output out
);

// Step 2: Register Declaration
// Declare four 1-bit registers to store the state of each D flip-flop in the shift register
reg dff0, dff1, dff2, dff3;

// Step 3: Sequential Logic Implementation
// Create an always block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Implement synchronous reset logic
    if (!resetn) begin
        // If resetn is 0 (active low), reset all D flip-flops to 0
        dff0 <= 1'b0;
        dff1 <= 1'b0;
        dff2 <= 1'b0;
        dff3 <= 1'b0;
    end else begin
        // Otherwise, perform the shifting operation
        dff0 <= in;     // dff0 gets the value of in
        dff1 <= dff0;   // dff1 gets the value of dff0
        dff2 <= dff1;   // dff2 gets the value of dff1
        dff3 <= dff2;   // dff3 gets the value of dff2
    end
end

// Step 4: Output Assignment
// Assign the value of dff3 to out to provide the final output of the shift register
assign out = dff3;

endmodule