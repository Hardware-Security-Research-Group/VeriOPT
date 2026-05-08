module TopModule (
    input clk,             // Clock signal
    input areset,          // Asynchronous reset signal (active high)
    input load,            // Load signal (synchronous, active high)
    input ena,             // Enable signal for shifting (synchronous, active high)
    input [3:0] data,      // 4-bit input data to be loaded
    output reg [3:0] q     // 4-bit output representing the shift register content
);

// Internal register to hold the state of the shift register
reg [3:0] q_reg;

// Always block for handling asynchronous reset, synchronous load, and shift operations
always @(posedge clk or posedge areset) begin
    // Step 3: Asynchronous Reset Logic
    if (areset) begin
        // If areset is high, reset the shift register to 0
        q_reg <= 4'b0000;
    end
    else begin
        // Step 4: Load and Shift Logic
        if (load) begin
            // If load is high, load the data into the shift register
            q_reg <= data;
        end
        else if (ena) begin
            // If enable is high, perform a right shift
            q_reg <= {1'b0, q_reg[3:1]}; // Shift right, q[3] becomes 0
        end
    end
end

// Step 5: Output Assignment
// Assign the internal register q_reg to the output q
assign q = q_reg;

endmodule