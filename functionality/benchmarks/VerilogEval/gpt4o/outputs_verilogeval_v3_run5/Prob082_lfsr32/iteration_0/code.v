module TopModule (
    input clk,         // Clock input
    input reset,       // Synchronous reset input (active high)
    output reg [31:0] q // 32-bit output register
);

    // Step 2: Register Declaration
    // Declare a 32-bit register to hold the current state of the LFSR
    reg [31:0] lfsr;

    // Step 3: Sequential Logic for LFSR
    always @(posedge clk) begin
        // Implement synchronous reset logic
        if (reset) begin
            // If reset is high, initialize lfsr to 32'h1
            lfsr <= 32'h1;
        end else begin
            // Otherwise, update the LFSR state
            // Shift the register to the right and apply XOR for taps
            lfsr <= {lfsr[30:0], 
                     lfsr[31] ^ lfsr[21] ^ lfsr[1] ^ lfsr[0]};
        end
    end

    // Step 4: Output Assignment
    // Continuously assign the value of the lfsr register to the output q
    assign q = lfsr;

endmodule