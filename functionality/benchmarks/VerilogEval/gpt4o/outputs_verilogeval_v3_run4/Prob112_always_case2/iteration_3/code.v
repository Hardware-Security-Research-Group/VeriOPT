module TopModule (
    input [3:0] in,       // Input port 'in' as a 4-bit bus
    output reg [1:0] pos  // Output port 'pos' as a 2-bit bus
);

    // Combinational logic for Priority Encoder with explicit checks
    always @(*) begin
        if (in[3]) begin
            pos = 2'b11;   // Fix: Explicitly check highest priority bit in[3]
        end else if (in[2]) begin
            pos = 2'b10;   // Fix: Explicitly check next priority bit in[2]
        end else if (in[1]) begin
            pos = 2'b01;   // Fix: Explicitly check next priority bit in[1]
        end else if (in[0]) begin
            pos = 2'b00;   // Fix: Explicitly check lowest priority bit in[0]
        end else begin
            pos = 2'b00;   // Default: Ensure output is zero if no bits are set
        end
    end

endmodule