// Step 1: Define the module interface
module TopModule(
    input clk, 
    input shift_ena, 
    input count_ena, 
    input data, 
    output [3:0] q
);

// Step 2: Determine the internal signals and registers
reg [3:0] q_reg = 4'd0; // Internal register to store the current value of the shift register
// Initialize q_reg to 0 to handle the initial value

// Step 3: Implement the shift register logic
// Step 4: Implement the down counter logic
// Step 5: Handle the clock edge
always @(posedge clk) begin
    // Step 6: Prioritize the shift operation when both shift_ena and count_ena are 1
    // If shift_ena is 1, shift the data into the most significant bit of q_reg
    if (shift_ena) begin
        // Shift the data into the most significant bit of q_reg
        q_reg <= {data, q_reg[3:1]};
    end 
    // If shift_ena is 0 and count_ena is 1, decrement the value of q_reg
    else if (count_ena && !shift_ena) begin
        // Decrement the value of q_reg if it is not 0
        if (q_reg != 4'd0) begin
            q_reg <= q_reg - 1'd1;
        end
    end 
    // Add this condition to handle the case when both shift_ena and count_ena are 0
    else begin
        // In this case, q_reg should not be updated
        q_reg <= q_reg;
    end
end

// Step 7: Assign the output
// Assign the value of q_reg to the output q
assign q = q_reg;

endmodule