module TopModule (
    input [3:0] in,       // Input port 'in' as a 4-bit bus
    output reg [1:0] pos  // Output port 'pos' as a 2-bit bus
);

    // Combinational logic for Priority Encoder
    always @(*) begin
        // Check the highest priority bit first
        if (in[3]) begin
            pos = 2'b11;  // If in[3] is high, set pos to 2'b11
        end else if (in[2]) begin
            pos = 2'b10;  // If in[2] is high, set pos to 2'b10
        end else if (in[1]) begin
            pos = 2'b01;  // If in[1] is high, set pos to 2'b01
        end else if (in[0]) begin
            pos = 2'b00;  // If in[0] is high, set pos to 2'b00
        end else begin
            pos = 2'b00;  // If all inputs are zero, output zero
        end
    end

endmodule