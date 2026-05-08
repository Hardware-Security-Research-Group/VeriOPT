module TopModule (
    input clk,
    input a,
    output reg q
);

// Internal Register
// Step 2: Declare internal registers
reg state;

// Initialization (Optional)
// Note: Initial block is not synthesizable, but can be used for simulation purposes
initial begin
    q = 1'b0; // Initialize q to a known state
end

// Step 3: Sequential Logic
// The always block is triggered on the positive edge of clk
always @(posedge clk) begin
    // Implement logic to set q to 1 if a is 0
    if (a == 1'b0) begin
        q <= 1'b1;
    end
    // Implement logic to reset q to 0 if a is 1
    else begin
        q <= 1'b0;
    end
end

// Step 4: Output Logic
// Assign the register q to the output port q
// This is already achieved by declaring q as an output reg

endmodule