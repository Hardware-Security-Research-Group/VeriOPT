module TopModule (
    input clk,
    input resetn,
    input in,
    output out
);

// Step 2: Register Declaration
// Declare four 1-bit registers for the D flip-flops in the shift register
reg dff0, dff1, dff2, dff3;

// Step 3: Synchronous Logic with Active-Low Reset
// Implement an always block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Step 4: Reset Logic
    // Check for active-low reset
    if (!resetn) begin
        // When reset is active, set all flip-flops to 0
        dff0 <= 1'b0;
        dff1 <= 1'b0;
        dff2 <= 1'b0;
        dff3 <= 1'b0;
    end else begin
        // Step 5: Shift Logic
        // Shift the input through the flip-flops
        dff0 <= in;
        dff1 <= dff0;
        dff2 <= dff1;
        dff3 <= dff2;
    end
end

// Step 6: Output Assignment
// Assign the output to the value of the last flip-flop
assign out = dff3;

endmodule