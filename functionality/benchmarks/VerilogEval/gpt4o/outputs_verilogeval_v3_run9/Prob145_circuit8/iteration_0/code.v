module TopModule (
    input clock,   // Input clock signal
    input a,       // Input signal 'a'
    output reg p,  // Output signal 'p'
    output reg q   // Output signal 'q'
);

// Step 2: Declare Registers
// Registers to hold the state of outputs 'p' and 'q'
reg p_next;
reg q_next;

// Step 5: Initialize Outputs
// Initial block to set initial conditions for 'p' and 'q'
initial begin
    p = 0;
    q = 0;
end

// Step 3: Rising Edge Logic
// Always block for rising edge of the clock
always @(posedge clock) begin
    // Determine the next state of 'p' based on input 'a'
    if (a) begin
        p_next = 1;
    end else begin
        p_next = 0;
    end
    // Update 'p' on the rising edge
    p <= p_next;
end

// Step 4: Falling Edge Logic
// Always block for falling edge of the clock
always @(negedge clock) begin
    // Determine the next state of 'q' based on current 'p'
    if (p) begin
        q_next = 1;
    end else begin
        q_next = 0;
    end
    // Update 'q' on the falling edge
    q <= q_next;
end

endmodule