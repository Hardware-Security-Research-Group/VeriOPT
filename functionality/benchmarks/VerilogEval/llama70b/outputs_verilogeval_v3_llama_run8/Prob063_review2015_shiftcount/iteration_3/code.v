module TopModule(
    input  clk,
    input  rst_n, // Added reset signal to initialize the circuit to a known state
    input  shift_ena,
    input  count_ena,
    input  data,
    output [3:0] q // Output port declaration
);

// Step 1.1: Declare the shift register (q_reg) as a 4-bit register
reg [3:0] q_reg; // Internal register to hold the current state of the shift register
// Fix: Renamed internal register to q_reg to avoid conflict with output port q

// Step 1.2: Implement the shift-in logic when shift_ena is 1
// Step 2.1: Implement the decrement logic when count_ena is 1
// Step 3.1: Implement the sequential logic to update the value of q_reg on the positive edge of the clock
always @(posedge clk or negedge rst_n) begin
    // Step 3.1: If reset signal is active, reset q_reg to 0
    if (~rst_n) begin
        // Reset q_reg to 0
        q_reg <= 4'd0; // Fix: Added comment to explain the reset logic
    end else begin
        // Step 1.2: If shift_ena is 1, shift the data into the most significant bit of q_reg
        if (shift_ena) begin
            // Shift the existing bits of q_reg to the right
            q_reg <= {data, q_reg[3:1]}; // Fix: Added comment to explain the shift logic
        end
        // Step 2.1: If count_ena is 1, decrement the value of q_reg
        else if (count_ena) begin
            // Decrement the value of q_reg
            if (q_reg == 4'd0) begin
                q_reg <= 4'd0; // Don't decrement below 0
            end else begin
                q_reg <= q_reg - 1; // Fix: Added comment to explain the decrement logic
            end
        end
        // If neither shift_ena nor count_ena is 1, don't change q_reg
        else begin
            q_reg <= q_reg; // Fix: Added comment to explain the no-change logic
        end
    end
    // Note: This implementation does not handle the case where both shift_ena and count_ena are 1
    // Fix: Added comment to explain the missing case
end

// Step 4.1: Assign the value of q_reg to the output port (q)
assign q = q_reg; // Fix: Assign the value of internal register q_reg to the output port q

endmodule