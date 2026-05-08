module TopModule (
    input clk,          // Clock signal
    input reset,        // Active-high synchronous reset
    output reg [4:0] q  // 5-bit output representing the LFSR state
);

    // Step 2: Reset Logic
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Set the LFSR output to 1 on reset
            q <= 5'b00001;
        end else begin
            // Step 3: LFSR Logic
            // Fix: Correct XOR feedback logic for maximal-length LFSR
            // Calculate new MSB by XORing the LSB with tapped bits (q[2] and q[4])
            q <= {q[0] ^ q[2] ^ q[4], q[4:1]};
        end
    end

    // Note: Output is inherently handled as q is declared as an output reg

endmodule