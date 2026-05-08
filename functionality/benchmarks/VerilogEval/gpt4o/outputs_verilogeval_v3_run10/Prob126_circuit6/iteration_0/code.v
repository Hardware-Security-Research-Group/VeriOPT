module TopModule(
    input [2:0] a,    // Step 1: Declare input port 'a' (3 bits)
    output reg [15:0] q // Step 1: Declare output port 'q' (16 bits)
);

    // Step 2: Implement combinational logic using always block
    always @(*) begin
        // Step 3: Mapping logic for input 'a' to output 'q'
        case (a)
            3'b000: q = 16'h1232; // a = 0, q = 1232
            3'b001: q = 16'haee0; // a = 1, q = aee0
            3'b010: q = 16'h27d4; // a = 2, q = 27d4
            3'b011: q = 16'h5a0e; // a = 3, q = 5a0e
            3'b100: q = 16'h2066; // a = 4, q = 2066
            3'b101: q = 16'h64ce; // a = 5, q = 64ce
            3'b110: q = 16'hc526; // a = 6, q = c526
            3'b111: q = 16'h2f19; // a = 7, q = 2f19
            default: q = 16'h0000; // Step 4: Default case for unexpected 'a'
        endcase
    end

    // Step 5: Test and validate the mapping against waveforms
    // Note: This step is performed outside of this code in a testbench.
    
endmodule