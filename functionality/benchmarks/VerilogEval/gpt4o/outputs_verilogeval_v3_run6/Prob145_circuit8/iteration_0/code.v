module TopModule (
    input clock,   // Input clock signal
    input a,       // Input signal 'a'
    output reg p,  // Output signal 'p'
    output reg q   // Output signal 'q'
);

    // Step 2: State Declaration
    initial begin
        p = 0;    // Initialize p to 0
        q = 0;    // Initialize q to 0
    end

    // Step 3: Sequential Logic for `p`
    always @(posedge clock) begin
        // Set `p` to 1 if `a` is 1; otherwise, set `p` to 0
        if (a)
            p <= 1;
        else
            p <= 0;
    end

    // Step 4: Sequential Logic for `q`
    always @(negedge clock) begin
        // Set `q` to 1 if `p` is 1; otherwise, set `q` to 0
        if (p)
            q <= 1;
        else
            q <= 0;
    end

endmodule