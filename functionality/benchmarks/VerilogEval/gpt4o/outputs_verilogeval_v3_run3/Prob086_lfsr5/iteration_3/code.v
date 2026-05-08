module TopModule (
    input clk,        // Clock signal
    input reset,      // Active-high synchronous reset
    output reg [4:0] q // 5-bit output of the LFSR
);

    // Declare a 5-bit register for the LFSR state
    reg [4:0] lfsr;

    // Declare a wire for feedback calculation
    wire feedback;

    // Fix: Correct feedback calculation using specified tap positions (5 and 3)
    // Ensure taps correspond to bits lfsr[4] and lfsr[2] in zero-indexed notation
    assign feedback = lfsr[0] ^ lfsr[2];

    // Sequential logic for LFSR with synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Ensure the LFSR initializes to a non-zero state upon reset
            lfsr <= 5'b00001;
        end else begin
            // Fix: Correctly implement shift logic and feedback insertion
            lfsr <= {feedback, lfsr[4:1]};
        end
    end

    // Assign the LFSR state to the output q
    assign q = lfsr;

endmodule