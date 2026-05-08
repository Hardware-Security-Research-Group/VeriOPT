module TopModule (
    input [2:0] a,     // 3-bit input
    output reg [15:0] q // 16-bit output
);

    // Combinational logic to map input 'a' to output 'q'
    always @(*) begin
        case (a)
            3'b000: q = 16'h1232; // Step 2: Map 'a = 0' to 'q = 1232'
            3'b001: q = 16'haee0; // Step 2: Map 'a = 1' to 'q = aee0'
            3'b010: q = 16'h27d4; // Step 2: Map 'a = 2' to 'q = 27d4'
            3'b011: q = 16'h5a0e; // Step 2: Map 'a = 3' to 'q = 5a0e'
            3'b100: q = 16'h2066; // Step 2: Map 'a = 4' to 'q = 2066'
            3'b101: q = 16'h64ce; // Step 2: Map 'a = 5' to 'q = 64ce'
            3'b110: q = 16'hc526; // Step 2: Map 'a = 6' to 'q = c526'
            3'b111: q = 16'h2f19; // Step 2: Map 'a = 7' to 'q = 2f19'
            default: q = 16'h0000; // Step 3: Default case to handle unexpected inputs
        endcase
    end

endmodule