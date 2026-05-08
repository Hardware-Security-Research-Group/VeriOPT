module TopModule (
    input  clk,
    input  d,
    output q
);

    // Step 2a: Declare internal register to capture input on positive edge
    reg q_pos;

    // Step 2b: Declare internal register to capture input on negative edge
    reg q_neg;

    // Step 2c: Declare internal wire to hold combined output
    wire q_comb;

    // Step 3: Implement Positive Edge Triggering
    // Step 3a: Create an always block sensitive to the positive edge of the clock
    always @(posedge clk) begin
        // Step 3b: Capture input 'd' into the q_pos register
        q_pos <= d;
    end

    // Step 4: Implement Negative Edge Triggering
    // Step 4a: Create an always block sensitive to the negative edge of the clock
    always @(negedge clk) begin
        // Step 4b: Capture input 'd' into the q_neg register
        q_neg <= d;
    end

    // Step 5: Combine Outputs
    // Step 5a: Use combinational logic to determine the output
    assign q_comb = q_pos ^ q_neg;

    // Step 6: Finalize the Output
    // Step 6a: Assign the combined result to the output 'q'
    assign q = q_comb;

endmodule