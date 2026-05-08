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
            // Fix: Ensure the LFSR is reset to 32'h1
            lfsr <= 32'h1;
        end else begin
            // Fix: Implement the Galois LFSR update logic correctly
            // Shift right and apply XOR for specified tap positions
            // Ensure correct taps and feedback for Galois LFSR
            lfsr <= {lfsr[30:0], (lfsr[31] ^ lfsr[21] ^ lfsr[1] ^ lfsr[0])};
        end
    end

    // Output Assignment
    // Continuously assign the value of the lfsr register to the output q
    assign q = lfsr;

endmodule