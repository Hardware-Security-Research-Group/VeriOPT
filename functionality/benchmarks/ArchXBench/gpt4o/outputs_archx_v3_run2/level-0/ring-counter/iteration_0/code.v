// Step 1: Module Declaration
module ring_counter4 (
    input clk,              // Clock input
    input rst,              // Synchronous reset (active high)
    output reg [3:0] q      // Output vector representing internal state
);

    // Step 2: Register Initialization
    initial begin
        q = 4'b0001;        // Initialize the register q to 4'b0001
    end

    // Step 3 & 4: Synchronous Reset Logic and Clock Edge Logic
    always @(posedge clk) begin
        if (rst) begin
            // Step 3: Implement synchronous reset logic
            q <= 4'b0001;   // Set q to 4'b0001 when rst is high
        end else begin
            // Step 5: Shift Operation (Clock Edge Handling)
            q <= {q[2:0], q[3]};  // Shift left and wrap the MSB to LSB
        end
    end

    // Step 6: Continuous Cycling
    // The design will automatically cycle through: 0001 → 0010 → 0100 → 1000 → 0001

endmodule