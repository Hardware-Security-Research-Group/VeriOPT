module TopModule (
    input clk,          // Clock input
    input shift_ena,    // Shift enable signal
    input count_ena,    // Count enable signal
    input data,         // Data input for shift operation
    output [3:0] q      // 4-bit output representing the shift register/counter
);

    // Step 2: Register Declaration
    reg [3:0] q_reg; // 4-bit register to store the current state

    // Step 3: Always Block for Sequential Logic
    always @(posedge clk) begin
        // Step 4: Shift Register Logic
        if (shift_ena) begin
            // Shift left and load data into MSB
            q_reg <= {q_reg[2:0], data};
        end
        // Step 5: Down Counter Logic
        else if (count_ena) begin
            // Decrement the register value by 1
            q_reg <= q_reg - 1;
        end
        // If both are not enabled, retain the current state
    end

    // Step 6: Output Assignment
    assign q = q_reg; // Assign the register value to output

endmodule