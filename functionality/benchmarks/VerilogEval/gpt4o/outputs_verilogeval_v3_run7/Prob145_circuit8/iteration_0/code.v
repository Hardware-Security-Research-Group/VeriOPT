module TopModule(
    input clock,
    input a,
    output reg p,
    output reg q
);

// Step 2: Declare Internal Registers
reg p_reg; // Register to hold the value of p
reg q_reg; // Register to hold the value of q

// Step 3: Implement Sequential Logic for `p`
always @(posedge clock) begin
    // Assign p_reg to 1 if `a` is 1 and `clock` is high, otherwise assign 0
    if (a)
        p_reg <= 1'b1;
    else
        p_reg <= 1'b0;
end

// Step 4: Implement Sequential Logic for `q`
always @(posedge clock) begin
    // Assign q_reg the value of p_reg to create a delayed version of `p`
    q_reg <= p_reg;
end

// Step 5: Assign Registers to Outputs
assign p = p_reg;
assign q = q_reg;

endmodule