// Step 1: Define the module interface
module TopModule(
    input clk, 
    input shift_ena, 
    input count_ena, 
    input data, 
    output [3:0] q
);

// Step 2: Determine the internal signals and registers
reg [3:0] q_reg; // Internal register to store the current value of the shift register

// Step 3: Implement the shift register logic
// When shift_ena is 1, shift the data into the most significant bit of q_reg
// Step 4: Implement the down counter logic
// When count_ena is 1, decrement the value of q_reg
always @(posedge clk) begin
    // Step 5: Handle the clock edge
    // Update the value of q_reg on the positive edge of the clock
    if (shift_ena) begin
        // Step 3: Implement the shift register logic
        // Shift the data into the most significant bit of q_reg
        q_reg <= {data, q_reg[3:1]};
    end else if (count_ena) begin
        // Step 4: Implement the down counter logic
        // Decrement the value of q_reg
        if (q_reg != 4'd0) begin
            q_reg <= q_reg - 1'd1;
        end
    end
end

// Step 6: Assign the output
assign q = q_reg;

// Step 7: Handle the case when both control inputs are 1
// Since we prioritize the shift operation when both control inputs are 1,
// the above always block already handles this case

endmodule