module TopModule (
    input  clk,   // Clock input
    input  d,     // Data input
    output reg q  // Data output
);

    // Step 1: Declare intermediate registers to hold the values on each clock edge
    reg q1;  // Register to hold value on posedge
    reg q2;  // Register to hold value on negedge

    // Step 2: Positive Edge Logic
    // Capture the input 'd' on the positive edge of the clock
    always @(posedge clk) begin
        q1 <= d;  // Assign the input 'd' to q1 on posedge(clk)
    end

    // Step 3: Negative Edge Logic
    // Capture the input 'd' on the negative edge of the clock
    always @(negedge clk) begin
        q2 <= d;  // Assign the input 'd' to q2 on negedge(clk)
    end

    // Step 4: Output Logic with Edge Tracking
    // Use a register to track the last active clock edge
    reg last_edge;  // 1 for posedge, 0 for negedge

    always @(posedge clk or negedge clk) begin
        if (clk) begin
            // On posedge, update 'q' with 'q1' and set last_edge
            q <= q1;
            last_edge <= 1;
        end else begin
            // On negedge, update 'q' with 'q2' and reset last_edge
            q <= q2;
            last_edge <= 0;
        end
    end

endmodule