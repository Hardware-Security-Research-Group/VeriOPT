module TopModule (
    input  clk,
    input  w,
    input  R,
    input  E,
    input  L,
    output reg Q
);

// Step 2: Declare internal register for output.
// Register to hold the current state of Q
reg Q_reg;

// Step 3: Implement the sequential logic for the shift register stage.
always @(posedge clk) begin
    // Step 4a: If L is asserted (high), load the value of R into Q_reg.
    if (L) begin
        Q_reg <= R;
    end
    // Step 4b: Else if E is asserted (high), shift the value from w into Q_reg.
    else if (E) begin
        Q_reg <= w;
    end
    // Step 4c: If neither L nor E are asserted, maintain the current value in Q_reg.
    else begin
        Q_reg <= Q_reg;
    end
end

// Step 5: Assign the output Q to the value of Q_reg.
assign Q = Q_reg;

endmodule