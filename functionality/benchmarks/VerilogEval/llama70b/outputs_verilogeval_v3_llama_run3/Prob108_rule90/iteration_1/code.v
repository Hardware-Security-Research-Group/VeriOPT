module TopModule(
    input clk,
    input load,
    input [511:0] data,
    // Fix: Declare q as an output reg instead of output wire
    output reg [511:0] q
);

// Step 1: Initialize the cellular automaton
reg [511:0] q_next; // internal signal to store the next state
always @(posedge clk) begin
    // Step 1a: Load the initial state when load is high
    if (load) begin
        q <= data; // load the initial state from data into q
    end else begin
        // Step 1b: Use the previous state to compute the next state
        q <= q_next; // update the state of the cellular automaton with the computed next state
    end
end

// Step 2: Compute the next state of each cell
always @(*) begin
    // Step 2a: Initialize q_next with the current state of q
    q_next = q;
    // Step 2b: Compute the next state for each cell
    for (int i = 0; i < 512; i++) begin
        // Step 2c: Handle the boundaries
        reg left, center, right;
        if (i == 0) begin
            left = 1'b0; // boundary is zero (off)
        end else begin
            left = q[i-1];
        end
        center = q[i];
        if (i == 511) begin
            right = 1'b0; // boundary is zero (off)
        end else begin
            right = q[i+1];
        end
        // Step 2d: Compute the next state using the XOR of the cell's two current neighbors
        q_next[i] = left ^ right;
    end
end

endmodule