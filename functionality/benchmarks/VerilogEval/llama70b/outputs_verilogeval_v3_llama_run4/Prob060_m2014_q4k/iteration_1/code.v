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
// Fix: Use a single always block that is sensitive to both the positive edge of the clock and the negative edge of the resetn signal
always @(posedge clk or negedge resetn) begin
    // Fix: Handle the asynchronous reset
    if (!resetn) begin
        // 4a: Reset the DFFs when the resetn signal is low
        q1 <= 1'b0;
        q2 <= 1'b0;
        q3 <= 1'b0;
        q4 <= 1'b0;
    end else begin
        // 3b: Connect the in signal to the input of the first DFF
        // and shift the bits
        q1 <= in;
        q2 <= q1;
        q3 <= q2;
        q4 <= q3;
    end
end

// Step 5: Assign the output
// 5a: Assign the output of the last DFF to the out port
assign out = q4;

endmodule