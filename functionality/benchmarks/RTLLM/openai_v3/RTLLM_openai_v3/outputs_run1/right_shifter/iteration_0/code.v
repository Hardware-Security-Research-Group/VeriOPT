module right_shifter (
    input clk,       // Clock signal
    input d,         // Input signal to be right-shifted
    output reg [7:0] q // Output signal representing the result of the right shift operation
);

// Step 2: Initialize q to 0
// Initial block to set the initial state of q to 0
initial begin
    q = 8'b0;
end

// Step 3: Implement right shift logic
// Always block triggered on the rising edge of the clock
always @(posedge clk) begin
    // Perform a right shift by 1 bit on register q
    q <= (q >> 1);
    // Insert the new input bit d into the most significant bit (MSB)
    q[7] <= d;
end

endmodule