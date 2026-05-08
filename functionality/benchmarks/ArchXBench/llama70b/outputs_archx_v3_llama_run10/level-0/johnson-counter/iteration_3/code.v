module johnson_counter4 (
    input clk,
    input rst,
    output reg [3:0] q
);

// Declare internal signals to track the state of q and rst
reg [3:0] q_reg; // Internal signal to track the state of q
reg rst_reg; // Internal signal to track the state of rst

// Implement the synchronous reset logic and Johnson counter logic
always @(posedge clk) begin
    // Check if rst is high
    if (rst) begin
        // Set initial value of q to 4'b0000 when rst is high
        q_reg <= 4'b0000;
        // Set rst_reg to 1 to track the state of rst
        rst_reg <= 1'b1;
    end else if (rst_reg) begin
        // If rst was previously high, set rst_reg to 0
        rst_reg <= 1'b0;
    end else begin
        // Execute Johnson counter logic when rst is low and previous state of rst was high
        // Shift left and feed back inverted MSB to LSB
        q_reg <= {q_reg[2:0], ~q_reg[3]};
    end
end

// Assign the internal signal q_reg to the output q
assign q = q_reg;

endmodule