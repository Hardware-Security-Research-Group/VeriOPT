module TopModule(
    input  clk,
    input  load,
    input  [1:0] ena,
    input  [99:0] data,
    output [99:0] q
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration above)

// Step 2: Define the internal signals and registers
reg [99:0] q_reg; // 100-bit register to store the rotated bits
reg [99:0] q_next; // 100-bit wire to store the next state of the rotator

// Step 3: Implement the load logic
always @(posedge clk) begin
    // Step 3: If load is high, load the data into the q_reg register
    if (load) begin
        q_reg <= data;
    end else begin
        // Step 4: Implement the rotation logic
        // If ena[1:0] is 2'b01, rotate the bits in q_reg one position to the right
        if (ena == 2'b01) begin
            // Step 5: Implement the rotation by one position to the right
            q_reg <= {q_reg[0], q_reg[99:1]};
        end 
        // If ena[1:0] is 2'b10, rotate the bits in q_reg one position to the left
        else if (ena == 2'b10) begin
            // Step 6: Implement the rotation by one position to the left
            q_reg <= {q_reg[98:0], q_reg[99]};
        end 
        // If ena[1:0] is 2'b00 or 2'b11, do not rotate the bits
        else begin
            q_reg <= q_reg;
        end
    end
end

// Step 7: Assign the output
always @(*) begin
    q <= q_reg;
end

endmodule