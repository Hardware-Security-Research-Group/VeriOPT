module TopModule (
    input clk,        // Clock signal
    input reset,      // Active-high synchronous reset
    output [4:0] q    // 5-bit output of the LFSR
);

    // Step 2: Declare a 5-bit register for the LFSR state
    reg [4:0] lfsr;

    // Step 3: Declare a wire for feedback calculation
    wire feedback;

    // Step 3: Calculate feedback using XOR operation on tap positions and LSB
    assign feedback = lfsr[0] ^ lfsr[2];

    // Step 4: Sequential logic for LFSR with synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            // Step 4: Reset Condition - Initialize LFSR to 1
            lfsr <= 5'b00001;
        end else begin
            // Step 4: Shift LFSR and update MSB with feedback
            lfsr <= {feedback, lfsr[4:1]};
        end
    end

    // Step 5: Assign the LFSR state to the output q
    assign q = lfsr;

endmodule