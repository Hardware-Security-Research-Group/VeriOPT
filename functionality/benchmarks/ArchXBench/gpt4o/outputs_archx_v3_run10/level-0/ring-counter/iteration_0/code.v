module ring_counter4 (
    input clk,
    input rst,
    output reg [3:0] q
);

    // Step 2: Register Initialization
    // Initialize the register q to 4'b0001 to ensure the counter starts correctly
    initial begin
        q = 4'b0001;
    end

    // Step 3 & 4: Synchronous Reset and Ring Counter Logic
    always @(posedge clk) begin
        // If the synchronous reset is active, reset q to 4'b0001
        if (rst) begin
            q <= 4'b0001; // Reset the counter
        end else begin
            // Shift the register left and wrap around the MSB to LSB
            q <= {q[2:0], q[3]}; // Circular left shift
        end
    end

    // Step 5: Output Assignment
    // The output assignment is handled by the always block as q is declared as output reg
endmodule