module TopModule(
    input  clk,
    input  resetn,
    input  [1:0] byteena,
    input  [15:0] d,
    output [15:0] q
);

// Step 1: Define the internal registers
reg [15:0] data_reg;

// Step 2: Implement the synchronous reset
// If resetn is 0, reset all flip-flops to 0
// Fix: Changed the reset to be synchronous by moving it inside the @(posedge clk) block
always @(posedge clk) begin
    if (~resetn) begin
        // Step 3: Reset all registers to 0
        // Fix: Now the reset is synchronous
        data_reg <= 16'd0;
    end else begin
        // Step 4: Implement the clock-triggered D flip-flops
        // Fix: Only update data_reg on the positive edge of the clock
        // If byteena[1] is 1, write to the upper byte (d[15:8])
        if (byteena[1]) begin
            data_reg[15:8] <= d[15:8];
        end else begin
            // Fix: If byteena[1] is 0, do not update the upper byte
            data_reg[15:8] <= data_reg[15:8];
        end
        // If byteena[0] is 1, write to the lower byte (d[7:0])
        if (byteena[0]) begin
            data_reg[7:0] <= d[7:0];
        end else begin
            // Fix: If byteena[0] is 0, do not update the lower byte
            data_reg[7:0] <= data_reg[7:0];
        end
    end
end

// Step 5: Assign the output
// Assign the output q to the current value of the data_reg register
assign q = data_reg;

endmodule