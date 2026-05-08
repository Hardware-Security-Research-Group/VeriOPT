module johnson_counter4 (
    input clk,
    input rst,
    output reg [3:0] q // Declare output port q as a reg
);

// Initial value of q is set to 4'b0000
initial q = 4'b0000; 

// Implement the synchronous reset logic and Johnson counter logic
always @(posedge clk or posedge rst) begin
    // Check if rst is high
    if (rst) begin
        // Reset the state register q to 4'b0000
        q <= 4'b0000;
    end else begin
        // Implement the Johnson counter logic: shift left and feed back inverted MSB to LSB
        q <= {q[2:0], ~q[3]};
    end
end

endmodule