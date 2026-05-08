module gray_counter8(
    input wire clk,
    input wire rst,
    output wire [7:0] count
);

// Step 1: Declare the module and parameters
parameter WIDTH = 8;
reg [WIDTH-1:0] binary_cnt; // Internal binary counter
reg [WIDTH-1:0] gray_cnt; // Internal Gray code counter

// Step 2: Internal binary counter
always @(posedge clk or posedge rst) begin
    // Step 2a: Declare an internal register to store the binary counter value
    if (rst) begin
        // Step 5a: Implement a synchronous active-high reset to reset the counter to a known state
        binary_cnt <= 'd0;
    end else begin
        // Step 2b: Implement a synchronous increment of the binary counter on the rising edge of the clock
        binary_cnt <= binary_cnt + 1'd1;
    end
end

// Step 3: Binary to Gray code conversion
always @(*) begin
    // Step 3a: Declare an internal register to store the Gray code value
    // Step 3b: Implement the binary to Gray code conversion using the formula: gray = binary ^ (binary >> 1)
    gray_cnt = binary_cnt ^ (binary_cnt >> 1);
end

// Step 4: Glitch-free Gray code sequence
always @(posedge clk or posedge rst) begin
    // Step 4a: Ensure that the Gray code sequence is glitch-free by using a synchronous reset
    if (rst) begin
        // Step 5b: Reset the internal registers to zero on reset
        count <= 'd0;
    end else begin
        // Step 6a: Assign the Gray code output to the count port
        count <= gray_cnt;
    end
end

endmodule