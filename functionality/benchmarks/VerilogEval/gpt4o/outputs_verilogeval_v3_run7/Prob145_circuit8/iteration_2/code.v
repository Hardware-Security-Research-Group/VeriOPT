module TopModule(
    input clock,
    input a,
    output reg p,
    output reg q
);

// Internal registers
reg a_prev; // Register to hold the previous value of a for edge detection

// Sequential logic for `p`
always @(posedge clock) begin
    // Refined Edge Detection: Check if `a` transitions from 0 to 1
    if (~a_prev && a) begin
        p <= 1'b1; // Set p to 1 on rising edge of `a`
    end else begin
        p <= 1'b0; // Otherwise keep p 0
    end
    a_prev <= a; // Update the previous value of `a` for edge detection
end

// Sequential logic for `q`
always @(posedge clock) begin
    // Adjusted Timing: Ensure `q` reflects the value of `p` accurately
    q <= p;
end

endmodule