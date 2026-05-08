// Step 1: Define the module interface
module TopModule(
    input clk,
    input shift_ena,
    input count_ena,
    input data,
    output [3:0] q
);

// Step 2: Define the internal registers and wires
reg [3:0] q_reg; // 4-bit register to store the current state of the shift register
wire [3:0] q_out; // wire to connect the output of the register to the output port q

// Step 3: Implement the shift register logic
always @(posedge clk) begin
    // Step 3: When shift_ena is 1, shift the data into the most significant bit of q_reg and shift the existing bits to the right
    if (shift_ena) begin
        q_reg <= {data, q_reg[3:1]};
    end
    // Step 4: When count_ena is 1, decrement the value stored in q_reg
    else if (count_ena) begin
        q_reg <= q_reg - 1;
    end
end

// Step 6: Assign the output
assign q_out = q_reg;
assign q = q_out;

// Step 7: Handle the reset condition
// Since the problem statement does not specify a reset signal, we will not implement a reset condition
// However, we can initialize the q_reg to 0
initial begin
    q_reg <= 4'd0;
end

endmodule