module gray_counter8(
    input wire clk,
    input wire rst,
    output wire [7:0] count
);

// Step 1: Declare the internal binary counter
reg [7:0] bin_count;

// Step 2: Initialize the binary counter and increment it on every rising edge of clk
always @(posedge clk or posedge rst) begin
    // Step 3: Reset the binary counter to 0 on reset
    if (rst) begin
        bin_count <= 8'd0;
    end else begin
        // Step 4: Increment the binary counter
        bin_count <= bin_count + 1;
    end
end

// Step 5: Convert binary to Gray code using the formula: gray = binary ^ (binary >> 1)
assign count = bin_count ^ (bin_count >> 1);

endmodule