module TopModule (
    input clock,
    input a,
    output reg p,
    output reg q
);

    // Step 5: Initialize p and q to eliminate undefined states
    initial begin
        p = 0;
        q = 0;
    end

    // Step 3: Implement logic for p on the rising edge of the clock
    always @(posedge clock) begin
        // If signal a is 1, set p to 1
        if (a) begin
            p <= 1;
        end else begin
            // If signal a is 0, set p to 0
            p <= 0;
        end
    end

    // Step 4: Implement logic for q on the falling edge of the clock
    always @(negedge clock) begin
        // If p is 1, set q to 1
        if (p) begin
            q <= 1;
        end else begin
            // If p is 0, set q to 0
            q <= 0;
        end
    end

endmodule