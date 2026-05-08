// Verilog code for a 4-bit Johnson counter

module johnson_counter4 (
    input clk,          // Clock input
    input rst,          // Synchronous reset (active high)
    output reg [3:0] q  // 4-bit output vector representing internal state
);

    // Step 3: Initialize the state of q to 4'b0000
    initial begin
        q = 4'b0000;
    end

    // Step 4: Always block for synchronous logic
    // Step 5: Check for reset condition
    // Step 6: Implement Johnson counter logic
    always @(posedge clk) begin
        if (rst) begin
            // Reset the state to 4'b0000
            q <= 4'b0000;  // Step 5: Synchronous reset logic
        end else begin
            // Shift left and feed back inverted MSB to LSB
            q <= {q[2:0], ~q[3]}; // Step 6: Johnson counter logic
        end
    end

endmodule