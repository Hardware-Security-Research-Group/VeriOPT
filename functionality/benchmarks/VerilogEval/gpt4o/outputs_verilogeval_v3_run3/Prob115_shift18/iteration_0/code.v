module TopModule (
    input clk,             // Clock input
    input load,            // Load signal
    input ena,             // Enable signal for shifting
    input [1:0] amount,    // Amount and direction of shift
    input [63:0] data,     // Data input for loading
    output reg [63:0] q    // 64-bit output of the shift register
);

// Register to hold the current value of the shift register
reg [63:0] q_reg;

// Always block for synchronous operations
always @(posedge clk) begin
    // Step 3: Synchronous Load
    if (load) begin
        // Load the 64-bit input data into the shift register
        q_reg <= data;
    end
    // Step 4: Shift Enable Logic
    else if (ena) begin
        // Step 5: Shift Operations
        case (amount)
            2'b00: q_reg <= q_reg << 1;   // Shift left by 1 bit
            2'b01: q_reg <= q_reg << 8;   // Shift left by 8 bits
            2'b10: q_reg <= q_reg >>> 1;  // Arithmetic shift right by 1 bit
            2'b11: q_reg <= q_reg >>> 8;  // Arithmetic shift right by 8 bits
        endcase
    end
end

// Step 6: Output Assignment
always @(*) begin
    // Assign the value of the internal register to the output
    q = q_reg;
end

endmodule