module TopModule (
    input clock,
    input a,
    output reg p,
    output reg q
);

// Register to hold the previous state of `p` for use in `q` logic
reg prev_p;

// Initial Conditions: Initialize p and q at the start to ensure known states
initial begin
    p = 0;
    q = 0;
    prev_p = 0;
end

// Process for `p`: Update on the positive edge of `clock`
always @(posedge clock) begin
    // Fix: Ensure `p` transitions correctly based on `a`
    if (a) begin
        p <= 1;
    end else begin
        p <= 0;
    end
end

// Process for `q`: Update on the negative edge of `clock`
always @(negedge clock) begin
    // Fix: Ensure `q` is set based on the previous state of `p`
    if (prev_p) begin
        q <= 1;
    end else begin
        q <= 0;
    end
    // Update `prev_p` with the current state of `p`
    prev_p <= p;
end

endmodule