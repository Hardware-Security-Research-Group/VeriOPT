module TopModule (
    input clock,   // Input clock signal
    input a,       // Input signal 'a'
    output reg p,  // Output signal 'p'
    output reg q   // Output signal 'q'
);

    // Initial state for `p` and `q`
    initial begin
        p = 0;    // Initialize p to 0
        q = 0;    // Initialize q to 0
    end

    // Step 3: Sequential Logic for `p`
    always @(posedge clock) begin
        // Fix: Ensure `p` is set to 1 when `a` is 1, and reset to 0 when `a` is 0
        if (a)
            p <= 1;
        else
            p <= 0;
    end

    // Step 4: Sequential Logic for `q`
    always @(negedge clock) begin
        // Fix: Ensure `q` is set to 1 if `p` was 1, remains 1 until the next falling edge
        if (p)
            q <= 1;
        else
            q <= 0;
    end

endmodule