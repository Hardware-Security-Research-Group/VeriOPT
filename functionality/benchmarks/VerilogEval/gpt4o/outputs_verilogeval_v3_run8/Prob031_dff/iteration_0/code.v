module TopModule(
    input clk,    // Clock input
    input d,      // Data input
    output q      // Data output
);

    // Declare a register to hold the state of the D flip-flop
    reg q_out;

    // Step 3: Implement the D Flip-Flop Logic
    // 3a. Use an always block triggered on the positive edge of the clock
    always @(posedge clk) begin
        // 3b. Assign the input 'd' to the register 'q_out' on the positive edge of 'clk'
        q_out <= d;
    end

    // Step 4: Assign the Output
    // 4a. Assign the value of 'q_out' to the output 'q'
    assign q = q_out;

endmodule