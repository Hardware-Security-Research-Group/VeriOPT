module TopModule (
    input clk,
    input load,
    input [511:0] data,
    output reg [511:0] q
);

// Step 2: Declare a 512-bit register `q`.
// This is already covered in the output port declaration as `q` is an output reg.

reg [511:0] next_state; // Temporary register to hold the next state of the cells

// Step 3: On the positive edge of `clk`, handle state initialization and transition.
always @(posedge clk) begin
    // Load the input data into the state if `load` is active.
    if (load) begin
        q <= data;
    end else begin
        // Step 4: Implement Rule 90 using XOR operations for each cell.
        // Compute the next state for each cell based on the Rule 90 logic.
        next_state[0] = 0 ^ q[1]; // Boundary condition: q[-1] is 0
        next_state[511] = q[510] ^ 0; // Boundary condition: q[512] is 0

        // Compute the next state for all cells except the boundary cells.
        for (integer i = 1; i < 511; i = i + 1) begin
            next_state[i] = q[i-1] ^ q[i+1];
        end

        // Step 5: Update `q` with the next state after computing it.
        q <= next_state;
    end
end

// Step 6: Assign the current state `q` to the output `q`.
// This is inherently done as `q` is an output reg.

endmodule