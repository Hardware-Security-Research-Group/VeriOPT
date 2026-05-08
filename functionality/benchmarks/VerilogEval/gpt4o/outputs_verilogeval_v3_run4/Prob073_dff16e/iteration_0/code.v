module TopModule (
    input clk,               // Input clock signal
    input resetn,            // Synchronous active-low reset
    input [1:0] byteena,     // 2-bit byte-enable signal
    input [15:0] d,          // 16-bit data input
    output reg [15:0] q      // 16-bit output register
);

// Step 3: Synchronous Reset and Clock Handling
always @(posedge clk) begin
    if (!resetn) begin
        // Reset condition: set q to 0
        q <= 16'b0; // Synchronous reset
    end else begin
        // Step 4: Byte-Enable Logic
        if (byteena[1]) begin
            q[15:8] <= d[15:8];  // Update upper byte
        end
        if (byteena[0]) begin
            q[7:0] <= d[7:0];   // Update lower byte
        end
    end
end

endmodule