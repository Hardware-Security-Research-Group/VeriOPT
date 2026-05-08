module gray_counter8(
    input wire clk,
    input wire rst,
    output wire [7:0] count
);

// Step 1: Declare the internal binary counter
reg [7:0] bin_count;

// Step 2: Implement the binary counter increment logic
always @(posedge clk) begin
    // Step 3: Implement the synchronous reset
    if (rst) begin
        // Reset the binary counter to 0
        bin_count <= 8'd0;
    end else begin
        // Increment the binary counter
        bin_count <= bin_count + 1'b1;
    end
end

// Step 4: Convert binary to Gray code
wire [7:0] gray_count;
assign gray_count = bin_count ^ (bin_count >> 1);

// Step 5: Ensure glitch-free Gray code sequence
reg [7:0] temp_gray;
always @(posedge clk) begin
    // Update the temp_gray register with the new Gray code value
    temp_gray <= gray_count;
end

// Step 6: Assign the temp_gray value to the output count
assign count = temp_gray;

endmodule