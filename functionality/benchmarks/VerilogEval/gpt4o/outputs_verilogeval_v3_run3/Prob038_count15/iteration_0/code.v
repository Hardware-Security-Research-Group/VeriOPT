module TopModule (
    input clk,        // Clock input
    input reset,      // Active high synchronous reset
    output [3:0] q    // 4-bit output for the counter
);

// Step 2: Declare Registers
// 2a. Declare a 4-bit register 'counter' to store the current count value
reg [3:0] counter;

// Step 3: Implement the Counter Logic
always @(posedge clk) begin
    // 3b. Implement the synchronous reset logic
    if (reset) begin
        counter <= 4'b0000; // Reset counter to 0
    end else begin
        // 3c. Increment the counter by 1 with wrap-around after 15
        counter <= counter + 1'b1; 
    end
end

// Step 4: Assign the Output
// 4a. Assign the value of 'counter' to the output 'q'
assign q = counter;

endmodule