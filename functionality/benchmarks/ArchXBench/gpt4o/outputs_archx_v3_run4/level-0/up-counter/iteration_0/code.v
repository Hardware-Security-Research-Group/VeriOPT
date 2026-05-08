module up_counter8(
    input clk,          // Clock signal
    input rst,          // Synchronous active-high reset
    output reg [7:0] count  // 8-bit output count
);

// Step 2: Define internal register to hold the count value
reg [7:0] count_reg;

// Step 3: Use always block for synchronous logic
always @(posedge clk) begin
    // Step 3a: Check for reset condition
    if (rst) begin
        // Step 3a.1: Reset the counter to 0
        count_reg <= 8'b00000000;
    end
    else begin
        // Step 4: Increment counter in absence of reset
        count_reg <= count_reg + 1'b1;
    end
end

// Step 5: Assign internal count to the output
assign count = count_reg;

endmodule