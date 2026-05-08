module TopModule(
    input clock,
    input a,
    output reg p,
    output reg q
);

// Internal registers to store the state of p and q
reg p_next, q_next;

// Always block to implement the logic for p
always @(posedge clock) begin
    // Step 3: Logic for p - On rising edge of clock
    if (a) begin
        // If a is 1, set p to 1
        p_next = 1;
    end else begin
        // If a is 0, set p to 0
        p_next = 0;
    end
    p <= p_next;
end

// Always block to implement the logic for q
always @(negedge clock) begin
    // Step 4: Logic for q - On falling edge of clock
    if (p) begin
        // If p is 1, set q to 1
        q_next = 1;
    end else begin
        // If p is 0, set q to 0
        q_next = 0;
    end
    q <= q_next;
end

endmodule