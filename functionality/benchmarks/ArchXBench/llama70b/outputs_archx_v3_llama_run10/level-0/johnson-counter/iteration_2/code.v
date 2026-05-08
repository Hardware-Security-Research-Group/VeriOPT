module johnson_counter4 (
    input clk,
    input rst,
    output reg [3:0] q
);

// Implement the synchronous reset logic and Johnson counter logic
// Fix: Set initial value of q to 4'b0000 when rst is high
always @(posedge clk or posedge rst) begin
    // Check if rst is high
    if (rst) begin
        // Set initial value of q to 4'b0000 when rst is high
        q <= 4'b0000;
    end else begin
        // Execute Johnson counter logic when rst is low
        // Shift left and feed back inverted MSB to LSB
        q <= {q[2:0], ~q[3]};
    end
end

endmodule