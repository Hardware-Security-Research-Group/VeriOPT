// Step 1: Module Declaration
module TopModule (
    input clk,      // Clock input
    input reset,    // Synchronous active-high reset
    input slowena,  // Enable signal for counting
    output reg [3:0] q // 4-bit output for the counter
);

// Step 2: Register Declaration
reg [3:0] count; // 4-bit register to store the count value

// Step 3: Counter Logic
always @(posedge clk) begin
    // Step 4: Reset Logic
    if (reset) begin
        count <= 4'd0; // Reset the counter to 0
    end else if (slowena) begin
        // Step 5: Counting Logic
        if (count == 4'd9) begin
            count <= 4'd0; // Reset to 0 after counting to 9
        end else begin
            count <= count + 1'b1; // Increment counter
        end
    end
end

// Step 6: Output Assignment
assign q = count; // Assign the current count value to output q

endmodule