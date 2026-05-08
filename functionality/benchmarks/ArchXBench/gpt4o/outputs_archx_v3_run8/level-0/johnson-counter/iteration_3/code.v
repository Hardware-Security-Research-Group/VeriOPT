module johnson_counter4 (
    input clk,         // Clock input
    input rst,         // Synchronous reset (active high)
    output reg [3:0] q // Output vector representing internal state
);

// Initial block to ensure q is initialized to zero at simulation start
initial begin
    q = 4'b0000; // Fix: Initialize q to ensure a known state at the beginning
end

// Always block for synchronous logic with reset
always @(posedge clk or posedge rst) begin
    // Fix: Ensure that reset condition is checked correctly
    if (rst) begin
        q <= 4'b0000; // Reset logic: initialize q to 0000 when reset is asserted
    end else begin
        // Johnson Counter Logic
        // Shift q left and feed back inverted MSB
        q <= {q[2:0], ~q[3]};
    end
end

endmodule