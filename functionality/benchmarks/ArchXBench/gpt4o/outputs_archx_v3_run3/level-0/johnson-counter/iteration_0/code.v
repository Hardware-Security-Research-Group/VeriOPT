module johnson_counter4 (
    input clk,  // Clock input
    input rst,  // Synchronous reset (active high)
    output [3:0] q  // Output vector representing internal state
);

    // Step 2: Register Initialization
    // Declare a 4-bit register to hold the current state of the counter
    reg [3:0] q_reg = 4'b0000;

    // Step 3: Synchronous Logic
    // Implement an always block sensitive to the rising edge of the clock
    always @(posedge clk) begin
        // Check for synchronous reset condition
        if (rst) begin
            // Reset condition: Initialize q_reg to 0000
            q_reg <= 4'b0000;
        end else begin
            // Step 4: Johnson Counter Logic
            // Shift left and feed back inverted MSB to LSB
            q_reg <= {q_reg[2:0], ~q_reg[3]};
        end
    end

    // Step 5: Output Assignment
    // Continuously assign the value of q_reg to the output q
    assign q = q_reg;

endmodule