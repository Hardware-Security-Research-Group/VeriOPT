module TopModule(
    input clk,
    input reset,
    output [3:0] q
);

// Step 2: Define the internal registers and wires
reg [3:0] q_reg; // 4-bit register to store the current count value
wire [3:0] q_out; // wire to connect the output of the register to the output port q

// Step 1: Assign the output (assign the value of q_reg to the output port q)
assign q = q_reg; // Step 5: Assign the output

// Step 6: Implement the sequential logic
always @(posedge clk) begin
    // Step 3: Implement the reset logic
    if (reset) begin
        // Reset the q_reg to 0 when the reset input is high
        q_reg <= 4'd0;
    end else begin
        // Step 4: Implement the counter logic
        if (q_reg == 4'd15) begin
            // Reset the q_reg to 0 if it has reached its maximum value (15)
            q_reg <= 4'd0;
        end else begin
            // Increment the q_reg by 1 on every positive edge of the clk signal
            q_reg <= q_reg + 4'd1;
        end
    end
end

endmodule