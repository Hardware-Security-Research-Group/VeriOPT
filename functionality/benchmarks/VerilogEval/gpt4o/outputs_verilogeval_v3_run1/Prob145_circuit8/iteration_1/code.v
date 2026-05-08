module TopModule (
    input wire clock,
    input wire a,
    output reg p,
    output reg q
);

// Internal state to detect edge of 'a'
reg a_prev;

// Always block for detecting edge of 'a' and setting 'p'
always @(posedge clock) begin
    // Fix: Store the previous state of 'a' for edge detection
    a_prev <= a;  
    // Fix: Set 'p' to 1 when there is a rising edge of 'a'
    if (a && !a_prev)
        p <= 1;
    else
        p <= 0;
end

// Always block for setting 'q' based on 'p'
always @(negedge clock) begin
    // Fix: Set 'q' when 'p' is set at the falling edge
    if (p)
        q <= 1;
    else
        q <= 0;
end

endmodule