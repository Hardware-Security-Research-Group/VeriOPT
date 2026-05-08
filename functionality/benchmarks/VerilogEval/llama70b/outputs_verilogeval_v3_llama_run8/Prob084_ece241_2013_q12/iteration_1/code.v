// Implementation Step 1: Define the module interface
module TopModule(
    input clk, 
    input enable, 
    input S, 
    input A, 
    input B, 
    input C, 
    output Z
);

// Implementation Step 2: Implement the 8-bit shift register
reg [7:0] Q;
always @(posedge clk) begin
    // Implementation Step 2a: Shift the register on positive edge of clock
    if (enable) begin
        // Implementation Step 2b: Shift in the input S
        Q[7:1] <= Q[6:0];
        Q[0] <= S;
    end
end

// Implementation Step 3: Implement the multiplexer logic
wire [2:0] addr;
assign addr = {A, B, C}; // Implementation Step 3a: Create a 3-bit address
// Fix: Change mux_out from wire to reg to allow assignment
reg mux_out; // Implementation Step 3b: Define the multiplexer output as reg
always @(*) begin
    // Implementation Step 3c: Define the multiplexer logic
    case (addr)
        3'b000: mux_out = Q[0]; // Implementation Step 3c: When ABC is 000, Z = Q[0]
        3'b001: mux_out = Q[1]; // Implementation Step 3c: When ABC is 001, Z = Q[1]
        3'b010: mux_out = Q[2]; // Implementation Step 3c: When ABC is 010, Z = Q[2]
        3'b011: mux_out = Q[3]; // Implementation Step 3c: When ABC is 011, Z = Q[3]
        3'b100: mux_out = Q[4]; // Implementation Step 3c: When ABC is 100, Z = Q[4]
        3'b101: mux_out = Q[5]; // Implementation Step 3c: When ABC is 101, Z = Q[5]
        3'b110: mux_out = Q[6]; // Implementation Step 3c: When ABC is 110, Z = Q[6]
        3'b111: mux_out = Q[7]; // Implementation Step 3c: When ABC is 111, Z = Q[7]
    endcase
end

// Implementation Step 4: Define the sequential logic
// Fix: Assign the value of mux_out to the output Z
assign Z = mux_out; // Implementation Step 4a: Output the multiplexer output

// Implementation Step 5: Combine the shift register and multiplexer logic
// Already combined in the above code

endmodule