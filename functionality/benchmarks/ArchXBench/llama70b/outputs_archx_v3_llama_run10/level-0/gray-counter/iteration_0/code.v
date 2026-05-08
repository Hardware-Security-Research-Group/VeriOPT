module gray_counter8(
    input wire clk,
    input wire rst,
    output wire [7:0] count
);

// Step 2: Define internal signals and registers
reg [7:0] bin_count; // Binary counter register
reg [7:0] gray_count; // Gray code register

// Step 3: Implement the binary counter
always @(posedge clk or posedge rst) begin
    // Implementation Step 3: If rst is high, reset bin_count to 0
    if (rst) begin
        bin_count <= 8'd0; // Reset binary counter
    end else begin
        // Implementation Step 3: Otherwise, increment bin_count on each rising edge of clk
        bin_count <= bin_count + 1'd1; // Increment binary counter
    end
end

// Step 4: Convert binary to Gray code
// Implementation Step 4: Use the formula gray = binary ^ (binary >> 1) to convert the binary count to Gray code
assign gray_count = bin_count ^ (bin_count >> 1); // Binary to Gray code conversion

// Step 5: Assign the Gray code to the output
// Implementation Step 5: Assign the calculated Gray code to the count output
assign count = gray_count; // Assign Gray code to output

// Step 6: Ensure correct reset behavior
// Implementation Step 6: Verified that the reset signal correctly resets the binary counter and consequently the Gray code output to 0
// This is ensured by the always block in Step 3 that resets bin_count when rst is high

endmodule