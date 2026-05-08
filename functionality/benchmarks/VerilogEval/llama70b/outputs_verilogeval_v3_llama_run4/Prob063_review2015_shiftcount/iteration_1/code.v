// Step 1: Define the module interface
module TopModule(
    input clk,
    input shift_ena,
    input count_ena,
    input data,
    output [3:0] q
);

// Step 2: Define the internal registers and wires
reg [3:0] q_reg = 4'd0; // Initialize q_reg to 0, Fix: Properly initialize q_reg to handle reset condition

// Step 3: Implement the shift register logic
always @(posedge clk) begin
    // Fix: Handle the case where shift_ena is 1 and count_ena is 0
    if (shift_ena && !count_ena) begin
        // Shift data into the most significant bit of q_reg and shift the existing bits to the right
        q_reg <= {data, q_reg[3:1]};
    end 
    // Fix: Handle the case where shift_ena is 0 and count_ena is 1
    else if (!shift_ena && count_ena) begin
        // Decrement the value stored in q_reg
        if (q_reg != 4'd0) begin
            // Fix: Check for underflow condition
            q_reg <= q_reg - 1;
        end
    end
    // Fix: Handle the case where both shift_ena and count_ena are 1
    else if (shift_ena && count_ena) begin
        // Fix: Prioritize shift_ena over count_ena when both are 1
        q_reg <= {data, q_reg[3:1]};
    end
    // Fix: Add an else condition to handle the case where both shift_ena and count_ena are 0
    else begin
        // Do nothing, keep the current value of q_reg
        q_reg <= q_reg;
    end
end

// Step 4: Assign the output
assign q = q_reg; // Assign the value of q_reg to the output q

endmodule