module TopModule (
    input clk,      // Clock signal
    input a,        // Input signal 'a'
    output [2:0] q  // 3-bit output 'q'
);

    // Step 2: Declare a 3-bit register to hold the state of the output 'q'
    reg [2:0] q_reg;

    // Step 3: Initialize q_reg to 4 at the start
    initial begin
        q_reg = 3'd4;
    end

    // Step 4: Use an always block triggered by the positive edge of 'clk'
    always @(posedge clk) begin
        // Step 5: Conditional logic based on 'a'
        if (a == 1'b0) begin
            // If 'a' is 0, increment q_reg
            q_reg <= q_reg + 1'd1;
            // Step 6: Handle rollover after q_reg reaches 6, reset to 0
            if (q_reg == 3'd6) begin
                q_reg <= 3'd0;
            end
        end
        // If 'a' is 1, q_reg remains unchanged (implicit in the else)
    end

    // Step 7: Continuously assign the value of q_reg to the output 'q'
    assign q = q_reg;

endmodule