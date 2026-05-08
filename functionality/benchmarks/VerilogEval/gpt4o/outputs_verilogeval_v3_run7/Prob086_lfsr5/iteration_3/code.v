module TopModule (
    input clk,         // Clock input
    input reset,       // Synchronous reset input (active high)
    output [4:0] q     // 5-bit output representing the LFSR state
);

    // Parameters
    parameter LFSR_WIDTH = 5; // Width of the LFSR
    
    // Register to hold the current state of the LFSR
    reg [LFSR_WIDTH-1:0] lfsr_reg;  // Current state of the LFSR

    // Declare feedback as a wire
    wire feedback;

    // Fix: Verify tap positions and calculate the feedback
    assign feedback = lfsr_reg[0] ^ lfsr_reg[2]; // Tap positions 5 and 3

    // LFSR Logic with synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Verify and set initial state to ensure correct sequence
            lfsr_reg <= 5'b00001; // Non-zero initial state
        end else begin
            // Fix: Correct state update logic by shifting and applying feedback
            lfsr_reg <= {lfsr_reg[3:0], feedback};
        end
    end

    // Output connection
    assign q = lfsr_reg; // Connect the LFSR state to the output

endmodule