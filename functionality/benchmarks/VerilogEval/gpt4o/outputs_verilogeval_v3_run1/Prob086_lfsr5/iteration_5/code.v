module TopModule (
    input clk,
    input reset,
    output reg [4:0] q  // Output is a 5-bit register
);

    // Declare a 5-bit register to hold the current state of the LFSR
    reg [4:0] lfsr;

    // Always block triggered on the positive edge of the clock
    always @(posedge clk) begin
        // Synchronous reset
        if (reset) begin
            // Fix: Ensure LFSR is initialized to a valid starting state
            lfsr <= 5'b00001;
        end else begin
            // Fix: Correct feedback logic for Galois LFSR with taps at positions 5 and 3
            // Feedback logic: XOR for tap positions (0-indexed for 5 and 3)
            wire feedback = lfsr[0] ^ lfsr[2];

            // Fix: Ensure correct shift operation by inserting feedback into the MSB
            lfsr <= {feedback, lfsr[4:1]};
        end
    end

    // Output assignment
    always @(*) begin
        q = lfsr;
    end

endmodule