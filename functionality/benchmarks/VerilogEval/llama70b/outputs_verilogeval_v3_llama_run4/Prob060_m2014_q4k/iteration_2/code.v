module TopModule(
    input clk,
    input resetn,
    input in,
    output out
);

// Step 1: Declare the module with the specified input and output ports
// (already done above)

// Step 2: Define the D flops
reg q1, q2, q3, q4;

// Step 3: Implement the shift register logic
// 3a: Connect the DFFs in a series to implement the shift register
// Fix: Use a synchronous reset, which is triggered on the positive edge of the clock
always @(posedge clk) begin
    // Fix: Handle the synchronous reset
    if (!resetn) begin
        // 4a: Reset the DFFs when the resetn signal is low
        q1 <= 1'b0; // Reset q1 to 0
        q2 <= 1'b0; // Reset q2 to 0
        q3 <= 1'b0; // Reset q3 to 0
        q4 <= 1'b0; // Reset q4 to 0
    end else begin
        // 3b: Connect the in signal to the input of the first DFF
        // and shift the bits
        q1 <= in; // Shift in to q1
        q2 <= q1; // Shift q1 to q2
        q3 <= q2; // Shift q2 to q3
        q4 <= q3; // Shift q3 to q4
    end
end

// Step 5: Assign the output
// 5a: Assign the output of the last DFF to the out port
assign out = q4; // Assign q4 to out

endmodule