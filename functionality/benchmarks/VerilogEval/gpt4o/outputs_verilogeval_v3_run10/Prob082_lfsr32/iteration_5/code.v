module TopModule (
    input clk,           // Clock signal
    input reset,         // Active high synchronous reset signal
    output reg [31:0] q  // 32-bit output of the LFSR
);

    // Register Declaration
    reg [31:0] q_reg;    // 32-bit register to store the current state of the LFSR

    // Step 3: Feedback Calculation
    wire feedback;       // 1-bit wire to hold the feedback value

    // Fix: Ensure correct XOR logic for feedback calculation with specified taps
    // Confirm tap positions for the Galois LFSR based on a known polynomial
    // Example polynomial: x^32 + x^22 + x^2 + x^1 + 1
    assign feedback = q_reg[0] ^ q_reg[1] ^ q_reg[21] ^ q_reg[31];

    // Step 4: Sequential Logic for LFSR
    always @(posedge clk) begin
        if (reset) begin
            // Reset Condition: Initialize q_reg to 32'h1
            q_reg <= 32'h1;
        end else begin
            // Shift Logic: Right shift q_reg and insert feedback at MSB
            q_reg <= {feedback, q_reg[31:1]};
        end
    end

    // Step 5: Output Assignment
    always @(posedge clk) begin
        if (reset) begin
            q <= 32'h1;  // Ensure q is set on reset
        end else begin
            q <= q_reg;  // Assign the value of q_reg to the output q
        end
    end

endmodule