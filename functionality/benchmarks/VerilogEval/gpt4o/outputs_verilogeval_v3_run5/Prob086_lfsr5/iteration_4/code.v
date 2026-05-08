module TopModule (
    input clk,          // Clock input
    input reset,        // Synchronous reset input (active high)
    output reg [4:0] q  // 5-bit output representing the LFSR state
);

    // Step 2: Register Initialization
    reg [4:0] lfsr;     // 5-bit register to hold the LFSR state

    // Step 3 and 4: LFSR Update Logic with Reset
    always @(posedge clk) begin
        if (reset) begin
            // Step 3: Reset Logic
            lfsr <= 5'b00001;  // Initialize LFSR with a non-zero value on reset
        end else begin
            // Step 4: Correct Shift and XOR Logic for LFSR Update
            // Fix: Re-evaluate the feedback logic for the Galois LFSR
            // Correct taps: XOR of the last bit with the second bit
            lfsr <= {lfsr[3:0], lfsr[4] ^ lfsr[2]}; // Correct tap positions for maximal-length LFSR
        end
    end

    // Step 5: Output Assignment
    assign q = lfsr; // Output the current state of the LFSR
endmodule