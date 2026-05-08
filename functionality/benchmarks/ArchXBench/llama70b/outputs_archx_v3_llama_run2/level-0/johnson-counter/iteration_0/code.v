module johnson_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 1: Define the module and its ports
// Already defined in the module declaration above

// Step 2: Initialize the internal state
reg [3:0] q_reg; // Internal state register
always @(posedge clk or posedge rst) begin
    // Step 2b: Use a reset statement to set the initial value of q
    if (rst) begin
        // Initialize q to 4'b0000
        q_reg <= 4'b0000;
    end else begin
        // Step 5: Implement the state update logic
        // Step 3: Implement the shift register
        // Step 4: Implement the feedback mechanism
        q_reg <= {~q_reg[3], q_reg[3:1]};
    end
end

// Step 6: Output the internal state
assign q = q_reg;

endmodule