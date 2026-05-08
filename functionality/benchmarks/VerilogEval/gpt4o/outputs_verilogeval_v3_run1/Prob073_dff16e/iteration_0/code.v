module TopModule (
    input wire clk,           // Clock signal
    input wire resetn,        // Synchronous active-low reset
    input wire [1:0] byteena, // Byte-enable signals for controlling write operations
    input wire [15:0] d,      // 16-bit data input
    output reg [15:0] q       // 16-bit data output
);

// Register to store the current state of the 16 flip-flops
reg [15:0] q_reg;

// Step 3: Synchronous logic for reset and data loading
always @(posedge clk) begin
    // Step 3a: Check if resetn is active (low)
    if (!resetn) begin
        q_reg <= 16'b0; // Reset all flip-flops to 0
    end else begin
        // Step 4: Byte-enable logic to control which bytes are written
        if (byteena[1]) begin
            q_reg[15:8] <= d[15:8]; // Step 4a: Update upper byte if byteena[1] is high
        end
        if (byteena[0]) begin
            q_reg[7:0] <= d[7:0];   // Step 4b: Update lower byte if byteena[0] is high
        end
    end
end

// Step 5: Continuously assign the register value to the output
assign q = q_reg;

endmodule