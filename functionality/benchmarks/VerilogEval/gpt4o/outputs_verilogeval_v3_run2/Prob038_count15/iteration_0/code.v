module TopModule(
    input clk,      // Clock signal
    input reset,    // Active high synchronous reset signal
    output reg [3:0] q  // 4-bit output representing the current count
);

// Step 2: Register Declaration
reg [3:0] counter; // 4-bit register to store the current count value

// Step 3 and Step 4: Always Block for Sequential Logic and Reset Logic
always @(posedge clk) begin
    if (reset) begin
        // Step 4: Reset Logic
        counter <= 4'b0000; // If reset is high, set counter to 0
    end else begin
        // Step 5: Counter Logic
        counter <= counter + 1'b1; // Increment the counter by 1
    end
end

// Step 6: Output Assignment
assign q = counter; // Assign the value of counter to the output q

endmodule