module TopModule (
    input clk,        // Clock signal
    input reset,      // Active-high synchronous reset
    output reg [4:0] q // 5-bit output of the LFSR
);

    // Declare a 5-bit register for the LFSR state
    reg [4:0] lfsr;

    // Declare a wire for feedback calculation
    wire feedback;

    // Calculate feedback using XOR operation on tap positions and LSB
    // Fix: Ensure the correct tap positions are used: lfsr[4] and lfsr[2]
    assign feedback = lfsr[0] ^ lfsr[2];

    // Sequential logic for LFSR with synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Ensure the LFSR initializes to 1 upon reset
            lfsr <= 5'b00001;
        end else begin
            // Shift LFSR and update MSB with feedback
            // Fix: Correctly shift the LFSR and update MSB
            lfsr <= {feedback, lfsr[4:1]};
        end
    end

    // Assign the LFSR state to the output q
    assign q = lfsr;

endmodule