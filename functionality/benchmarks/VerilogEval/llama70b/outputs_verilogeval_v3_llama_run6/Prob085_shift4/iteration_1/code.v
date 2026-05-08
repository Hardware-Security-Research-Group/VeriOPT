module TopModule(
    input clk,
    input areset,
    input load,
    input ena,
    input [3:0] data,
    output reg [3:0] q
);

// Step 2: Define the internal signals and registers
reg [3:0] q_reg; // 4-bit register to store the contents of the shift register
reg [3:0] q_next; // 4-bit wire to store the next value of the shift register

// Step 3: Implement the asynchronous reset logic
// Fix: Changed to negedge areset to make the reset asynchronous
always @(posedge clk or negedge areset) begin
    // Step 3: Reset the q_reg to zero when areset is asserted
    if (!areset) begin
        // Fix: Reset q_reg to 0 when areset is asserted
        q_reg <= 4'd0;
    end else begin
        // Step 6: Update the q_reg with the next value
        q_reg <= q_next;
    end
end

// Step 4: Implement the load logic
// Step 5: Implement the enable logic
// Step 6: Implement the priority logic
always @(*) begin
    // Step 4: Check if load is asserted
    if (load) begin
        // Step 4: Assign the value of data to q_next
        q_next <= data;
    end else if (ena) begin
        // Step 5: Shift the value of q_reg one bit to the right
        q_next <= {1'b0, q_reg[3:1]};
    end else begin
        // Step 6: If neither load nor ena is asserted, keep the current value
        q_next <= q_reg;
    end
end

// Step 7: Update the output
always @(posedge clk) begin
    // Step 7: Assign the value of q_reg to q
    q <= q_reg;
end

endmodule