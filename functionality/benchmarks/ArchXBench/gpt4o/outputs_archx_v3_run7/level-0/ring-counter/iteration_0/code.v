module ring_counter4 (
    input clk,      // Clock input
    input rst,      // Synchronous reset (active high)
    output [3:0] q  // Output vector representing internal state
);

    // Step 2: Register Declaration
    reg [3:0] q_reg;  // Register to hold the current state of the ring counter

    // Step 3: Output Assignment
    assign q = q_reg; // Assign the internal register to the output

    // Step 4: Synchronous Logic Implementation
    always @(posedge clk) begin
        // Step 5: Synchronous Reset Logic
        if (rst) begin
            q_reg <= 4'b0001; // Initialize q_reg to 0001 on reset
        end else begin
            // Step 6: State Transition Logic
            q_reg <= {q_reg[2:0], q_reg[3]}; // Shift left and wrap MSB to LSB
        end
    end

    // Step 7: State Sequence Verification
    // Ensures the sequence: 0001 → 0010 → 0100 → 1000 → 0001

endmodule