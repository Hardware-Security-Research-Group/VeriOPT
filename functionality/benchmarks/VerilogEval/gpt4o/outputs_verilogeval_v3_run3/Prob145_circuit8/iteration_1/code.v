module TopModule (
    input clock,
    input a,
    output reg p,
    output reg q
);

    // Internal state register to keep track of the previous clock state
    reg prev_clock;

    // Initial block to set the initial values of outputs and internal registers
    initial begin
        p = 0;
        q = 0;
        prev_clock = 0;
    end

    // Always block to detect clock edges and update p and q
    always @(posedge clock or negedge clock) begin
        // Check for rising edge of clock
        if (clock && !prev_clock) begin
            // Fix: Ensure `p` is set to 1 on rising edge when `a` is 1
            if (a) begin
                p <= 1; // Set `p` to 1 if `a` is 1
            end
        end

        // Check for falling edge of clock
        if (!clock && prev_clock) begin
            // Fix: Ensure `q` is set to 1 on falling edge
            q <= 1;

            // Fix: Reset both `p` and `q` to 0 if `a` is 1 on falling edge
            if (a) begin
                p <= 0;
                q <= 0;
            end
        end

        // Update the previous clock state
        prev_clock <= clock;
    end

endmodule