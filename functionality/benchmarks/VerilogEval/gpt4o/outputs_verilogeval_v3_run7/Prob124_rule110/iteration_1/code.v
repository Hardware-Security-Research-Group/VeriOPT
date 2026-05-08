module TopModule (
    input clk,
    input load,
    input [511:0] data,
    output reg [511:0] q
);

    // Current State Register
    reg [511:0] current_state;

    // Next State Logic
    reg [511:0] next_state; // Fix: Changed next_state from wire to reg for proper assignment
    integer i;

    always @(*) begin
        for (i = 0; i < 512; i = i + 1) begin
            // Determine left, center, and right states
            // Boundary conditions: assume q[-1] = 0 and q[512] = 0
            wire left = (i == 0) ? 0 : current_state[i-1];
            wire center = current_state[i];
            wire right = (i == 511) ? 0 : current_state[i+1];

            // Apply Rule 110 logic; ensure proper assignment
            next_state[i] = (left & ~center & ~right) | (~left & center & right) | (~left & center & ~right);
        end
    end

    // Load Functionality
    always @(posedge clk) begin
        if (load) begin
            // Load the state with input data
            current_state <= data;
        end
        else begin
            // Update Current State with calculated next state
            current_state <= next_state;
        end
    end

    // Output Assignment
    always @(posedge clk) begin
        q <= current_state;
    end

endmodule