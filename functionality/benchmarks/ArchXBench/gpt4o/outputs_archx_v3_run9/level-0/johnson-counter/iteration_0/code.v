// Module Declaration for 4-bit Johnson Counter
module johnson_counter4 (
    input clk,        // Clock input
    input rst,        // Synchronous reset (active high)
    output [3:0] q    // Output vector representing internal state
);

    // Register Declaration
    reg [3:0] q_reg;  // 4-bit register to hold the current state

    // Step 2: Register Initialization
    // Initialize q_reg to 4'b0000
    initial begin
        q_reg = 4'b0000;
    end

    // Step 3: Always Block for Synchronous Operation
    // Trigger on the positive edge of clk and synchronous reset
    always @(posedge clk) begin
        // Step 4: Synchronous Reset Logic
        if (rst) begin
            // If rst is high, reset q_reg to 4'b0000
            q_reg <= 4'b0000;
        end else begin
            // Step 5: State Transition Logic
            // Shift the q_reg register left by one position
            // Assign inverted MSB to LSB
            q_reg <= {q_reg[2:0], ~q_reg[3]};
        end
    end

    // Step 6: Output Assignment
    // Assign the current value of q_reg to the output q
    assign q = q_reg;

endmodule