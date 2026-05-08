module TopModule (
    input wire clk,       // Clock signal
    input wire reset,     // Synchronous reset signal (active high)
    input wire [7:0] d,   // 8-bit input data
    output reg [7:0] q    // 8-bit output data
);

// Step 3: Always block for D Flip-Flop Logic
always @(negedge clk) begin
    // Check for Reset
    if (reset) begin
        // If reset is high, set q to 0x34
        q <= 8'b00110100; // 0x34 in binary
    end else begin
        // Else, transfer input d to output q
        q <= d;
    end
end

endmodule