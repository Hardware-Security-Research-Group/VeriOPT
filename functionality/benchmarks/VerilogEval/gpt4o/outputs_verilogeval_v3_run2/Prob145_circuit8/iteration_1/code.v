module TopModule (
    input clock,
    input a,
    output reg p,
    output reg q
);

    // State variable to track previous state of 'a'
    reg prev_a; // Used to detect rising edge of 'a'

    // Initialize p, q, and prev_a to eliminate undefined states
    initial begin
        p = 0;
        q = 0;
        prev_a = 0; // Initialize prev_a to 0
    end

    // Fix: Logic for p with an additional check for rising edge of 'a'
    always @(posedge clock) begin
        if (a && !prev_a) begin 
            // Detect rising edge of 'a'
            p <= 1; // Set p to 1 when 'a' transitions from 0 to 1
        end else begin
            p <= 0; // Reset p to 0 when 'a' is 0
        end
        prev_a <= a; // Update prev_a with the current state of 'a'
    end

    // Logic for q remains the same
    always @(negedge clock) begin
        if (p) begin
            q <= 1; // Set q to 1 if p is 1
        end else begin
            q <= 0; // Reset q to 0 if p is 0
        end
    end

endmodule