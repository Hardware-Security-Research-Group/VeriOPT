// Step 1: Module Declaration
module TopModule(
    input  clk,
    input  resetn,
    input  [1:0] byteena,
    input  [15:0] d,
    output [15:0] q
);

// Step 2: D Flip-Flop Declaration
reg [15:0] q_reg;

// Step 3: Byte-Enable Logic
// For each byte of the data, use the corresponding byte-enable signal to control whether the data should be written to the flip-flops
// Fix: Modified the sensitivity list to only include posedge clk to implement a synchronous reset
always @(posedge clk) begin
    // Step 4: Reset Logic
    if (!resetn) begin
        // If resetn is low, reset all flip-flops to 0
        q_reg <= 16'd0;
    end else begin
        // If byteena[1] is high, write the upper byte of d to the upper byte of q_reg
        if (byteena[1]) begin
            // Write the upper byte of d to the upper byte of q_reg
            q_reg[15:8] <= d[15:8];
        end
        // If byteena[0] is high, write the lower byte of d to the lower byte of q_reg
        if (byteena[0]) begin
            // Write the lower byte of d to the lower byte of q_reg
            q_reg[7:0] <= d[7:0];
        end
    end
end

// Step 5: Output Assignment
// Assign the output of the flip-flops to the output port (q)
assign q = q_reg;

endmodule