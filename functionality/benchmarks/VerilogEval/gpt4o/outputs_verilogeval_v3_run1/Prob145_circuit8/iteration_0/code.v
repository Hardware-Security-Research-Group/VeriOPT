module TopModule (
    input wire clock,
    input wire a,
    output reg p,
    output reg q
);

// Step 2: Declare Registers
// Registers to hold the state of p and q
reg p_next, q_next;

// Step 3: Implement the Sequential Logic for p
always @(posedge clock) begin
    // If a is 1, set p to 1; otherwise, set p to 0
    if (a)
        p <= 1;
    else
        p <= 0;
end

// Step 4: Implement the Logic for q
always @(negedge clock) begin
    // Set q to 1 when p is 1
    if (p)
        q <= 1;
    else
        q <= 0;
end

endmodule