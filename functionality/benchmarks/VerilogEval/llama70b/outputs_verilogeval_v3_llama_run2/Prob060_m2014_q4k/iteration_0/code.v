module TopModule(
    input  clk,
    input  resetn,
    input  in,
    output out
);

// Step 1: Define the internal registers
reg [3:0] shift_reg; // 4-bit register to store the shifted values

// Step 2: Implement the shift register logic
always @(posedge clk) begin
    // Step 3: Implement the shift register logic
    if (~resetn) begin // reset condition
        // Step 4: Implement the reset logic
        shift_reg <= 4'd0; // reset the register to 0
    end else begin
        // Step 3: Implement the shift register logic
        shift_reg <= {shift_reg[2:0], in}; // shift the values to the left and load the input value
    end
end

// Step 5: Implement the output logic
assign out = shift_reg[3]; // assign the most significant bit to the output

endmodule