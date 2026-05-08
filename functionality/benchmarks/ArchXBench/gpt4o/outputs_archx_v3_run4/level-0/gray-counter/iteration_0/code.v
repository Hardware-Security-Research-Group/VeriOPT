module gray_counter8(
    input wire clk,          // Clock signal
    input wire rst,          // Synchronous active-high reset
    output reg [7:0] count   // Output: Gray code sequence
);

// Step 2: Declare Internal Registers
reg [7:0] binary_count;      // Internal register for binary counter

// Step 3: Binary Counter Logic
always @(posedge clk) begin
    if (rst) begin
        // Step 3b.i: Reset the binary counter to zero
        binary_count <= 8'b0;
    end else begin
        // Step 3b.ii: Increment the binary counter by one
        binary_count <= binary_count + 8'b1;
    end
end

// Step 4: Binary to Gray Code Conversion
always @(posedge clk) begin
    // Convert binary_count to gray_count using the formula
    count <= binary_count ^ (binary_count >> 1);
end

endmodule