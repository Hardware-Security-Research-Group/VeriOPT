module TopModule (
    input [3:0] in,       // Input port 'in' as a 4-bit bus
    output reg [1:0] pos  // Output port 'pos' as a 2-bit bus
);

    // Combinational logic for Priority Encoder using casez
    always @(*) begin
        casez (in)
            4'b1???: pos = 2'b11; // Fix: Ensure in[3] has highest priority, output 2'b11
            4'b01??: pos = 2'b10; // Fix: Ensure in[2] is checked next, output 2'b10
            4'b001?: pos = 2'b01; // Fix: Ensure in[1] is checked after in[2], output 2'b01
            4'b0001: pos = 2'b00; // Fix: Ensure in[0] is lowest priority, output 2'b00
            default: pos = 2'b00; // Handle zero input case, output zero
        endcase
    end

endmodule