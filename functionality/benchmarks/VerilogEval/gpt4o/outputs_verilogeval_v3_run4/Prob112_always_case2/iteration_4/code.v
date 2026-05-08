module TopModule (
    input [3:0] in,       // Input port 'in' as a 4-bit bus
    output reg [1:0] pos  // Output port 'pos' as a 2-bit bus
);

    // Combinational logic for Priority Encoder with clear priority handling
    always @(*) begin
        // Default output if no bits are set
        pos = 2'b00; // Fix: Explicitly set default output to handle zero input case

        // Check each bit from highest to lowest priority
        if (in[3]) begin
            pos = 2'b11;   // Fix: Set pos to 2'b11 for highest priority bit in[3]
        end
        else if (in[2]) begin
            pos = 2'b10;   // Fix: Set pos to 2'b10 for next priority bit in[2]
        end
        else if (in[1]) begin
            pos = 2'b01;   // Fix: Set pos to 2'b01 for next priority bit in[1]
        end
        else if (in[0]) begin
            pos = 2'b00;   // Fix: Set pos to 2'b00 for lowest priority bit in[0]
        end
    end

endmodule