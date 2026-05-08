module right_shifter (
    input clk,    // Clock signal
    input d,      // Input signal to be right-shifted
    output reg [7:0] q  // Output signal representing the result of the right shift operation
);

// Step 2: Initialize the register
initial begin
    q = 8'b0;  // Initialize the register q to 0
end

// Step 3: Create an always block for synchronous operation
always @(posedge clk) begin
    // Step 4: Right shift operation
    q <= {d, q[7:1]};  // Shift right and insert new bit d at the MSB
end

endmodule