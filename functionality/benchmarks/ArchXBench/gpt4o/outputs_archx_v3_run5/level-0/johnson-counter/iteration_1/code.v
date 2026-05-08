// Verilog code for a 4-bit Johnson Counter (Twisted Ring Counter)

module johnson_counter4 (
    input clk,           // Clock input
    input rst,           // Synchronous reset (active high)
    output reg [3:0] q   // Output vector representing internal state
);

// Register Declaration
// Declare a 4-bit register to hold the current state of the Johnson counter

// Always block for synchronous logic
// Implement the logic to update the state of the Johnson counter
always @(posedge clk) begin
    if (rst) begin
        // Step 3: Initialize the state on reset
        q <= 4'b0000; // Reset the state to 0000 when rst is high
    end else begin
        // Step 4: Shift left and feedback inverted MSB to LSB
        q <= {q[2:0], ~q[3]}; // Shift left and assign inverted MSB to LSB
    end
end

// Fix: Removed the redundant assignment `assign q = q;` as it was unnecessary
// The output `q` is directly driven by the `always` block

endmodule