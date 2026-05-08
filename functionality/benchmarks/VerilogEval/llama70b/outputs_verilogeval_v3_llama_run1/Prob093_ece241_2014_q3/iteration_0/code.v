// Step 1: Define the module interface
module TopModule(
    input c, 
    input d, 
    output reg [3:0] mux_in
);

// Step 2: Determine the multiplexer configuration
// We need 4 2-to-1 multiplexers to implement the circuit

// Step 3: Implement the 2-to-1 multiplexers
// We will use the inputs (c, d) and the selector inputs (a, b) to control the 2-to-1 multiplexers
// For ab = 00
reg m00;
always @(*) begin
    // Implementation step: Use 2-to-1 multiplexer to select between c and d
    m00 = (c == 1'b1) ? 1'b1 : 1'b0;
end

// For ab = 01
reg m01;
always @(*) begin
    // Implementation step: Use 2-to-1 multiplexer to select between c and d
    m01 = (d == 1'b1) ? 1'b1 : 1'b0;
end

// For ab = 11
reg m11;
always @(*) begin
    // Implementation step: Use 2-to-1 multiplexer to select between c and d
    m11 = (c == 1'b1 || d == 1'b1) ? 1'b1 : 1'b0;
end

// For ab = 10
reg m10;
always @(*) begin
    // Implementation step: Use 2-to-1 multiplexer to select between c and d
    m10 = (c == 1'b1 || d == 1'b1) ? 1'b1 : 1'b0;
end

// Step 4: Implement the 4-to-1 multiplexer
// We will use the outputs of the 2-to-1 multiplexers as inputs to the 4-to-1 multiplexer
// Use the selector inputs (a, b) to control the 4-to-1 multiplexer
always @(*) begin
    // Implementation step: Use 4-to-1 multiplexer to select between m00, m01, m11, and m10
    case ({1'b0, 1'b0})
        2'b00: mux_in = {1'b0, 1'b0, 1'b0, m00};
        2'b01: mux_in = {1'b0, 1'b0, 1'b0, m01};
        2'b11: mux_in = {1'b0, 1'b0, 1'b0, m11};
        2'b10: mux_in = {1'b0, 1'b0, 1'b0, m10};
    endcase
end

endmodule