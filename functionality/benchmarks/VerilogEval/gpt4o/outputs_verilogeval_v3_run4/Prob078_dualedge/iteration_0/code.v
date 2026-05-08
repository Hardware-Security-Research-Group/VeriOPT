module TopModule (
    input clk,  // Clock signal
    input d,    // Data input
    output reg q // Output
);

    // Step 1: Declare registers for capturing data on both clock edges
    reg q_pos; // Register to store data on positive edge of clk
    reg q_neg; // Register to store data on negative edge of clk

    // Step 2: Capture data on the positive edge of the clock
    always @(posedge clk) begin
        // Store the input 'd' into q_pos on the positive edge of clk
        q_pos <= d;
    end

    // Step 3: Capture data on the negative edge of the clock
    always @(negedge clk) begin
        // Store the input 'd' into q_neg on the negative edge of clk
        q_neg <= d;
    end

    // Step 4: Combine the results to produce the output
    always @(posedge clk or negedge clk) begin
        // Combine q_pos and q_neg to produce the final output q
        q <= clk ? q_pos : q_neg;
    end

endmodule