module TopModule (
    input clk,         // Clock input
    input reset,       // Synchronous reset input (active high)
    output [4:0] q     // 5-bit output representing the LFSR state
);

    // Parameters
    parameter LFSR_WIDTH = 5; // Width of the LFSR
    
    // Registers to hold current and next state of the LFSR
    reg [LFSR_WIDTH-1:0] lfsr_reg;  // Current state of the LFSR
    reg [LFSR_WIDTH-1:0] next_lfsr; // Next state of the LFSR

    // Declare feedback as a wire
    wire feedback;

    // Fix: Calculate feedback based on taps at positions 5 and 3
    assign feedback = lfsr_reg[0] ^ lfsr_reg[2];

    // LFSR Logic with synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Set LFSR to a non-zero initial state on reset
            lfsr_reg <= 5'b00001;
        end else begin
            // Fix: Update the LFSR state by shifting and applying feedback
            next_lfsr[4] <= lfsr_reg[0];
            next_lfsr[3] <= lfsr_reg[4];
            next_lfsr[2] <= lfsr_reg[3];
            next_lfsr[1] <= lfsr_reg[2];
            next_lfsr[0] <= feedback;
            
            // Assign the next state to the current state
            lfsr_reg <= next_lfsr;
        end
    end

    // Output connection
    assign q = lfsr_reg; // Connect the LFSR state to the output

endmodule