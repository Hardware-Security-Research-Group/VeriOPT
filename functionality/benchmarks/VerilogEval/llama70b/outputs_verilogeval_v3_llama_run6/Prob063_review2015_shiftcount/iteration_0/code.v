module TopModule(
    input clk,
    input shift_ena,
    input count_ena,
    input data,
    output [3:0] q
);

// Step 1: Define the internal registers and wires
reg [3:0] q_reg; // 4-bit register to store the current value of the shift register/counter
wire [3:0] q_out; // wire to connect the output of the register to the output port q

// Step 2: Implement the clock and reset logic
always @(posedge clk) begin
    // Step 3: Implement the shift register logic
    if (shift_ena) begin
        // Shift the data into the most significant bit of the register q_reg
        q_reg <= {data, q_reg[3:1]};
    end
    // Step 4: Implement the down counter logic
    else if (count_ena) begin
        // Decrement the value in the register q_reg
        if (q_reg!= 0) begin
            q_reg <= q_reg - 1;
        end
    end
end

// Step 5: Assign the output
assign q = q_reg;

// Step 6: Initialize the register q_reg to 0
initial begin
    q_reg <= 4'd0;
end

endmodule