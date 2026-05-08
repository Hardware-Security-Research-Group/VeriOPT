module johnson_counter4 (
    input clk,
    input rst,
    output reg [3:0] q
);

// Initialize q to 4'b0000
initial q = 4'b0000; // Set initial value of q to 4'b0000

// Implement the synchronous reset logic and Johnson counter logic
always @(posedge clk) begin
    // Check if rst is high
    if (rst) begin
        // Set initial value of q to 4'b0000 when rst is high
        q <= 4'b0000; // Reset q to 4'b0000
    end else begin
        // Execute Johnson counter logic when rst is low
        // Shift left and feed back inverted MSB to LSB
        q <= {q[2:0], ~q[3]}; // Execute Johnson counter logic
    end
end

endmodule