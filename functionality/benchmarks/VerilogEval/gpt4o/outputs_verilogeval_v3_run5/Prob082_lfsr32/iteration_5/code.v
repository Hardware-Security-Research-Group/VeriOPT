module TopModule (
    input clk,         // Clock input
    input reset,       // Synchronous reset input (active high)
    output reg [31:0] q // 32-bit output register
);

    // Register Declaration
    reg [31:0] lfsr;

    // Sequential Logic for LFSR
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Reset the LFSR to 32'h1 to start from a known state
            lfsr <= 32'h1;
        end else begin
            // Fix: Implement the Galois LFSR update logic correctly
            // XOR the specified tap positions: 32, 22, 2, and 1
            // Shift right and insert the feedback into the MSB
            lfsr <= {lfsr[30:0], (lfsr[0] ^ lfsr[1] ^ lfsr[21] ^ lfsr[31])};
        end
    end

    // Output Assignment
    // Continuously assign the value of the lfsr register to the output q
    assign q = lfsr;

endmodule