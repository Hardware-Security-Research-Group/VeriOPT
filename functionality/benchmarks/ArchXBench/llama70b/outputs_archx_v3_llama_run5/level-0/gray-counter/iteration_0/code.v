// Step 1: Declare the module and its ports
module gray_counter8(
    input wire clk,
    input wire rst,
    output wire [7:0] count
);

// Step 2: Define internal signals and registers
reg [7:0] bin_count; // internal binary counter
reg [7:0] gray_count; // Gray code equivalent of the binary count

// Step 3: Implement the binary counter
always @(posedge clk or posedge rst) begin
    // Implement the binary counter
    if (rst) begin
        // Reset bin_count to 0 when rst is high
        bin_count <= 8'd0;
    end else begin
        // Increment bin_count on the rising edge of clk
        bin_count <= bin_count + 1;
    end
end

// Step 4: Convert binary to Gray code
always @(*) begin
    // Convert bin_count to Gray code using the formula: gray = binary ^ (binary >> 1)
    gray_count = bin_count ^ (bin_count >> 1);
end

// Step 5: Assign output
assign count = gray_count; // Assign gray_count to the output count

// Step 6 and 7: Ensure glitch-free Gray code sequence and reliable reset behavior
// The above implementation ensures that the Gray code sequence starts from 0 when rst is high
// and that only one bit changes between consecutive Gray code values.

endmodule