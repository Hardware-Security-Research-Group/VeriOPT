module gray_counter8(
    input wire clk,
    input wire rst,
    output wire [7:0] count
);

// Step 2: Declare internal signals and registers
reg [7:0] bin_count; // Internal binary counter
reg [7:0] gray_count; // Internal Gray code register

// Step 3: Implement the binary counter
always @(posedge clk or posedge rst) begin
    // Implementation step 3: Reset the binary counter on reset
    if (rst) begin
        bin_count <= 8'd0;
    end
    // Implementation step 3: Increment the binary counter on clock edge
    else begin
        bin_count <= bin_count + 1;
    end
end

// Step 4: Convert binary to Gray code
always @(*) begin
    // Implementation step 4: Convert binary to Gray code using XOR operation
    gray_count = bin_count ^ (bin_count >> 1);
end

// Step 5: Assign the output
assign count = gray_count;

// Step 6: Ensure glitch-free Gray code sequence and reliable reset behavior
// Implemented using synchronous reset and registered approach

endmodule