module johnson_counter4 (
    input clk,           // Clock input
    input rst,           // Synchronous reset (active high)
    output [3:0] q       // Output vector representing internal state
);

    // Step 2: Internal register to hold the current state
    reg [3:0] q_reg;

    // Step 3: Always block for synchronous reset and clock edge logic
    always @(posedge clk) begin
        // Step 4: Check for reset condition
        if (rst) begin
            // Reset logic: Initialize q_reg to 4'b0000
            q_reg <= 4'b0000;
        end else begin
            // Step 5: Johnson counter logic
            // Shift left and invert MSB to LSB
            q_reg <= {q_reg[2:0], ~q_reg[3]};
        end
    end

    // Step 6: Continuous assignment to output port
    assign q = q_reg;

endmodule