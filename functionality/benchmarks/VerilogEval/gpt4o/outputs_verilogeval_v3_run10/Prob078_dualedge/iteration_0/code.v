module TopModule (
    input  clk,  // Clock input
    input  d,    // Data input
    output q     // Output
);

    // Step 2: Positive Edge Flip-Flop
    reg q_pos;
    always @(posedge clk) begin
        q_pos <= d; // Store data on the positive edge of the clock
    end

    // Step 3: Negative Edge Flip-Flop
    reg q_neg;
    always @(negedge clk) begin
        q_neg <= d; // Store data on the negative edge of the clock
    end

    // Step 4: Combine the Outputs
    reg q_combined;
    always @(*) begin
        // Use the current clock state to determine which edge's data to use
        if (clk) begin
            q_combined = q_neg; // Use data from negative edge when clock is high
        end else begin
            q_combined = q_pos; // Use data from positive edge when clock is low
        end
    end

    // Step 5: Output Assignment
    assign q = q_combined; // Assign the combined output to q

endmodule