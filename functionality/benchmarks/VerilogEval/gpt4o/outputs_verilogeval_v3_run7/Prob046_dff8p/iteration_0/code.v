module TopModule (
    input clk,           // Input clock signal
    input reset,         // Input reset signal (active high)
    input [7:0] d,       // 8-bit input data
    output [7:0] q       // 8-bit output data
);

    // Step 2: Register Declaration
    // Declare a register to hold the output state of the 8 D flip-flops
    reg [7:0] q_reg;

    // Step 3: Always Block for D Flip-Flops
    // Triggered on the negative edge of the clock
    always @(negedge clk) begin
        // Synchronous Reset Logic
        if (reset) begin
            // If reset is high, set q_reg to 0x34
            q_reg <= 8'b00110100;
        end else begin
            // Otherwise, assign input d to q_reg
            q_reg <= d;
        end
    end

    // Step 4: Output Assignment
    // Assign the value of q_reg to the output q
    assign q = q_reg;

endmodule