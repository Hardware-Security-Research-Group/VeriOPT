module TopModule (
    input clk,             // Clock input
    input resetn,          // Active-low synchronous reset
    input [1:0] byteena,   // Byte-enable inputs
    input [15:0] d,        // 16-bit data input
    output reg [15:0] q    // 16-bit data output
);

// Step 2: Register for Output
// Define a 16-bit register to store the output value of the flip-flops
reg [15:0] q_reg;

// Step 3: Synchronous Reset and Byte-enable Logic
// Use an always block triggered by the positive edge of clk
always @(posedge clk) begin
    // Implement synchronous reset logic
    if (!resetn) begin
        q_reg <= 16'b0;  // If resetn is low, set q_reg to 0
    end
    else begin
        // Implement byte-enable logic
        if (byteena[1]) begin
            q_reg[15:8] <= d[15:8];  // Update upper byte if byteena[1] is high
        end
        if (byteena[0]) begin
            q_reg[7:0] <= d[7:0];    // Update lower byte if byteena[0] is high
        end
    end
end

// Step 4: Assign Output
// Continuously assign the value of q_reg to the output q
assign q = q_reg;

endmodule