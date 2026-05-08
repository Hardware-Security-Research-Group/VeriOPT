module TopModule(
    input  clk,
    input  load,
    input  ena,
    input  [1:0] amount,
    input  [63:0] data,
    output [63:0] q
);

// Step 1: Module Declaration
// The module is already declared above.

// Step 2: Internal Signal Declaration
reg [63:0] q_reg; // internal signal to store the current state of the shift register

// Initialize q_reg to 0 at the beginning of the simulation
initial begin
    // Fix: Initialize q_reg to 0 to avoid unknown values
    q_reg <= 64'd0;
end

// Step 3: Load Logic
// Implement the load logic to load the shift register with the input data when the load signal is active high.
always @(posedge clk) begin
    if (load) begin // if load signal is active high
        // Step 3: Load the input data into the shift register
        q_reg <= data;
    end else if (ena) begin // if enable signal is active high
        // Step 4: Shift Logic
        case (amount)
            2'b00: begin // left shift by 1 bit
                // Step 4: Left Shift by 1 bit
                q_reg <= {q_reg[62:0], 1'b0}; // shift left by 1 bit and fill the MSB with 0
            end
            2'b01: begin // left shift by 8 bits
                // Step 4: Left Shift by 8 bits
                q_reg <= {q_reg[55:0], 8'd0}; // shift left by 8 bits and fill the MSB with 0
            end
            2'b10: begin // right shift by 1 bit
                // Step 4: Right Shift by 1 bit
                // Fix: Implement arithmetic right shift by filling the MSB with the sign bit
                q_reg <= {q_reg[63], q_reg[63:1]}; 
            end
            2'b11: begin // right shift by 8 bits
                // Step 4: Right Shift by 8 bits
                // Fix: Implement arithmetic right shift by filling the MSB with the sign bit
                // Fix: Use an additional set of curly braces to ensure correct syntax
                q_reg <= { {8{q_reg[63]}}, q_reg[55:0] }; // shift right by 8 bits and fill the MSB with the sign bit
            end
        endcase
    end
end

// Step 5: Enable Logic
// The enable logic is already implemented in the load and shift logic above.

// Step 6: Output Assignment
// Assign the final value of the shift register to the output q.
assign q = q_reg;

endmodule