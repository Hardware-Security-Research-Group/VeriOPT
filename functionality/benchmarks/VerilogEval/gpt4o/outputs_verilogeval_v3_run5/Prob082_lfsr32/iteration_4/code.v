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
            // Fix: Correct the LFSR reset to 32'h1
            lfsr <= 32'h1;
        end else begin
            // Fix: Implement the Galois LFSR update logic correctly
            // Correct feedback and shift logic with specified tap positions
            // Ensure taps and feedback are applied accurately
            lfsr <= {lfsr[30:0], (lfsr[31] ^ lfsr[21] ^ lfsr[1] ^ lfsr[0])};
        end
    end

    // Output Assignment
    // Continuously assign the value of the lfsr register to the output q
    assign q = lfsr;

endmodule