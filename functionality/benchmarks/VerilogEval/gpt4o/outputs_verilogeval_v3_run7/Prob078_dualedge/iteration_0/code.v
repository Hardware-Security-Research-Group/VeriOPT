module TopModule (
    input clk,   // Input clock signal
    input d,     // Input data signal
    output q     // Output data signal
);

    // Step 1: Declare registers to capture data on clock edges
    reg q_pos; // Register for capturing data on positive edge
    reg q_neg; // Register for capturing data on negative edge

    // Step 2: Capture data on the positive edge of the clock
    always @(posedge clk) begin
        q_pos <= d; // Assign input d to q_pos on positive edge of clock
    end

    // Step 3: Capture data on the negative edge of the clock
    always @(negedge clk) begin
        q_neg <= d; // Assign input d to q_neg on negative edge of clock
    end

    // Step 4: Combine results based on the clock signal
    assign q = clk ? q_pos : q_neg; // Output q_pos if clk is high, q_neg if clk is low

endmodule