module johnson_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 1: Define the module and its ports
// Already defined in the module declaration above

// Step 2: Initialize the internal state
reg [3:0] q_reg; // Internal state register
// Fix: Initialize q_reg with 0000 when the simulation starts
initial begin
    // Initialize q_reg with 0000 to avoid unknown value (x) at the start of simulation
    q_reg = 4'b0000;
end

// Step 3: Implement the shift register and feedback mechanism
// Step 4: Implement the feedback mechanism
// Step 5: Implement the state update logic
always @(posedge clk or posedge rst) begin
    // Step 2b: Use a reset statement to set the initial value of q
    if (rst) begin
        // Reset q_reg to 0000 when rst is high
        q_reg <= 4'b0000;
    end else begin
        // Step 3: Implement the shift register
        // Step 4: Implement the feedback mechanism
        // Step 5: Implement the state update logic
        // Shift left and feed back inverted MSB to LSB
        q_reg <= {q_reg[2:0], ~q_reg[3]};
    end
end

// Step 6: Output the internal state
assign q = q_reg;

endmodule