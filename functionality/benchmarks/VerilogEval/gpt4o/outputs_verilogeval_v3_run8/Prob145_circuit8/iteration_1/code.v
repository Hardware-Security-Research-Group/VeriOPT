module TopModule (
    input clock,
    input a,
    output reg p,
    output reg q
);

// Internal register for edge detection
reg a_prev;

// Initial reset logic
initial begin
    // Initialize outputs and previous state of `a`
    p = 0;
    q = 0;
    a_prev = 0;
end

// Edge detection and logic for `p`
always @(posedge clock) begin
    // Check for rising edge of `a`
    if (a_prev == 0 && a == 1) begin
        // Rising edge detected, set `p` to 1
        p <= 1;
    end else if (a_prev == 1 && a == 0) begin
        // Falling edge detected, set `p` to 0
        p <= 0;
    end
    // Update previous state of `a`
    a_prev <= a;
end

// Logic for `q`
always @(posedge clock) begin
    // Update `q` based on the state of `p` and `a`
    if (p == 1 && a == 0) begin
        // Specific condition for setting `q` to 1
        q <= 1;
    end else if (p == 0) begin
        // Reset `q` to 0 when `p` is 0
        q <= 0;
    end
end

endmodule