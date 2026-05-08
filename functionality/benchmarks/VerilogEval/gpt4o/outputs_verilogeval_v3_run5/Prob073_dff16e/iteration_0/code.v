module TopModule (
    input wire clk,            // Clock signal
    input wire resetn,         // Synchronous active-low reset
    input wire [1:0] byteena,  // Byte-enable input (2 bits)
    input wire [15:0] d,       // Data input (16 bits)
    output reg [15:0] q        // Data output (16 bits)
);

// Step 2: Register Declaration
// Declare a 16-bit register to store the current state of the D flip-flops
reg [15:0] q_reg;

// Step 3: Always Block for D Flip-Flops
// Use an always block triggered on the positive edge of clk
always @(posedge clk) begin
    // Step 3a: Check for synchronous reset
    if (!resetn) begin
        // If resetn is low, set q_reg to 16'b0
        q_reg <= 16'b0;
    end else begin
        // Step 3b: Handle byte-enable logic
        // If byteena[1] is high, update the upper byte q_reg[15:8] with d[15:8]
        if (byteena[1]) begin
            q_reg[15:8] <= d[15:8];
        end
        // If byteena[0] is high, update the lower byte q_reg[7:0] with d[7:0]
        if (byteena[0]) begin
            q_reg[7:0] <= d[7:0];
        end
        // If both byteena bits are low, q_reg retains its current value
    end
end

// Step 4: Output Assignment
// Assign q_reg to the output q
assign q = q_reg;

endmodule