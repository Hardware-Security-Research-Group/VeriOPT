module TopModule (
    input clock,
    input a,
    output reg p,
    output reg q
);

    // Internal state registers
    reg prev_clock;

    // Initial block to set the initial values of outputs and internal registers
    initial begin
        p = 0;
        q = 0;
        prev_clock = 0;
    end

    // Always block to detect clock edges and update p and q
    always @(posedge clock or negedge clock) begin
        // Step 4: Logic for `p`
        if (clock && !prev_clock) begin
            // Rising edge detected
            if (a) begin
                p <= 1; // Set `p` to 1 if `a` is 1
            end
        end

        // Step 5: Logic for `q`
        if (!clock && prev_clock) begin
            // Falling edge detected
            q <= 1; // Set `q` to 1

            if (a) begin
                // Reset both `p` and `q` to 0 if `a` is 1
                p <= 0;
                q <= 0;
            end
        end

        // Update the previous clock state
        prev_clock <= clock;
    end

endmodule