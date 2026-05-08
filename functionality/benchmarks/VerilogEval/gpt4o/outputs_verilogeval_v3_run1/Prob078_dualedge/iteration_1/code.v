module TopModule (
    input  clk,
    input  d,
    output reg q
);

    // Step 2a: Declare internal register to capture input on positive edge
    reg q_pos;

    // Step 2b: Declare internal register to capture input on negative edge
    reg q_neg;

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
    // Fix: Use a multiplexer to select between q_pos and q_neg based on clk
    always @(*) begin
        // Fix: If clock is high, output from q_pos; if low, output from q_neg
        q = clk ? q_pos : q_neg;
    end

endmodule