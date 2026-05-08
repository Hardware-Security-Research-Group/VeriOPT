module TopModule (
    input clk,   // Input clock signal
    input d,     // Input data signal
    output q     // Output signal
);

    // Step 2: Register Declaration
    // Declare a register to hold the state of the D flip-flop
    reg q_reg;

    // Step 3: Always Block for Sequential Logic
    // Always block triggered on the positive edge of the clock
    always @(posedge clk) begin
        // Substep 3a: Assign the value of 'd' to 'q_reg' at the positive edge of the clock
        q_reg <= d;
    end

    // Step 4: Output Assignment
    // Continuously assign the value of 'q_reg' to the output 'q'
    assign q = q_reg;

endmodule