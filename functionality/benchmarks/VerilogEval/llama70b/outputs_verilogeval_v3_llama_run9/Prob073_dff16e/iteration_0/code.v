module TopModule(
    input  clk,
    input  resetn,
    input  [1:0] byteena,
    input  [15:0] d,
    output [15:0] q
);

// Step 1: Define the internal registers
reg [15:0] data_reg;

// Step 2: Implement the byte-enable logic
// We will use two 8-bit registers to store the upper and lower bytes
reg [7:0] upper_byte;
reg [7:0] lower_byte;

// Step 3: Implement the synchronous reset
// If resetn is 0, reset all flip-flops to 0
always @(posedge clk or negedge resetn) begin
    if (~resetn) begin
        // Step 4: Reset all registers to 0
        data_reg <= 16'd0;
    end else begin
        // Step 5: Implement the clock-triggered D flip-flops
        if (byteena[1]) begin
            // If byteena[1] is 1, write to the upper byte (d[15:8])
            data_reg[15:8] <= d[15:8];
        end
        if (byteena[0]) begin
            // If byteena[0] is 1, write to the lower byte (d[7:0])
            data_reg[7:0] <= d[7:0];
        end
    end
end

// Step 6: Assign the output
assign q = data_reg;

endmodule