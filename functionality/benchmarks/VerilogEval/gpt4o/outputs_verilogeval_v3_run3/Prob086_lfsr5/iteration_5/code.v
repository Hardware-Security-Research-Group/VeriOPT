module TopModule (
    input clk,        // Clock signal
    input reset,      // Active-high synchronous reset
    output reg [4:0] q // 5-bit output of the LFSR
);

    // Declare a 5-bit register for the LFSR state
    reg [4:0] lfsr;

    // Declare a wire for feedback calculation
    wire feedback;

    // Correction: Ensure feedback calculation uses correct tap positions for a 5-bit LFSR
    // The feedback should be calculated using XOR of bits with taps at positions 5 and 3
    assign feedback = lfsr[0] ^ lfsr[2]; // Correct tap positions

    // Sequential logic for LFSR with synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            // Ensure the LFSR initializes to a non-zero state upon reset
            lfsr <= 5'b00001;
        end else begin
            // Correctly implement shift logic and feedback insertion
            lfsr <= {feedback, lfsr[4:1]};
        end
    end

    // Assign the LFSR state to the output q
    assign q = lfsr;

endmodule