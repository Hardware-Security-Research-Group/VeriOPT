// Step 1: Declare the module and ports
module johnson_counter4 (
    input clk,
    input rst,
    output reg [3:0] q // Output vector representing internal state
);

// Step 2: Declare the internal signals and registers
reg [3:0] q_reg; // 4-bit register to store internal state
reg msb; // Most significant bit of q_reg

// Initialize q_reg to 4'b0000 at the start
initial begin
    q_reg <= 4'b0000; // Initialize q_reg to 4'b0000
end

// Step 3: Implement the reset logic
// On the rising edge of the clock, if rst is high, reset q_reg to 4'b0000
always @(posedge clk or posedge rst) begin
    // Step 3: Implement the reset logic
    if (rst) begin
        // Reset q_reg to 4'b0000
        q_reg <= 4'b0000;
    end
end

// Step 4: Implement the shift and feedback logic
// On the rising edge of the clock, if rst is low, shift bits of q_reg to the left
// Feed back the inverted most significant bit of q_reg to the least significant bit
always @(posedge clk) begin
    // Step 4: Implement the shift and feedback logic
    if (!rst) begin
        // Fix: Check if q_reg is 4'b0000 and set it to 4'b0001 on the next clock edge
        if (q_reg == 4'b0000) begin
            // Set q_reg to 4'b0001 on the next clock edge
            q_reg <= 4'b0001;
        end else begin
            // Invert the most significant bit
            msb = ~q_reg[3];
            // Shift left and feed back the inverted MSB
            q_reg <= {q_reg[2:0], msb};
        end
    end
end

// Step 5: Assign the output
// Assign the value of q_reg to the output q
assign q = q_reg;

endmodule