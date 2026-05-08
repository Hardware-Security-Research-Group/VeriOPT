module TopModule (
    input clock,
    input a,
    output reg p,
    output reg q
);

// Step 2: Register Declarations
// Declare registers to hold the state of the outputs
reg prev_p; // Register to hold the previous state of p for use in q logic

// Step 5: Initial Conditions
// Initialize p and q at the start to ensure known states
initial begin
    p = 0;
    q = 0;
    prev_p = 0;
end

// Step 3: Process for `p`
// Create an always block sensitive to the positive edge of `clock`
always @(posedge clock) begin
    // If `a` is 1, set `p` to 1
    // Otherwise, set `p` to 0
    if (a) begin
        p <= 1;
    end else begin
        p <= 0;
    end
end

// Step 4: Process for `q`
// Create an always block sensitive to the negative edge of `clock`
always @(negedge clock) begin
    // If `p` is 1, set `q` to 1
    // Otherwise, set `q` to 0 if `p` is 0 on the previous positive clock edge
    if (prev_p) begin
        q <= 1;
    end else begin
        q <= 0;
    end
    // Update prev_p with the current state of p
    prev_p <= p;
end

endmodule