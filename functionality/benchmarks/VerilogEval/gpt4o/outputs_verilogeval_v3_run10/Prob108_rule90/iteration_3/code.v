module TopModule (
    input wire clk,
    input wire load,
    input wire [511:0] data,
    output reg [511:0] q
);

    // Temporary register to hold the next state of the cells
    reg [511:0] next_q;

    // Declare loop variable outside of the always block to fix syntax error
    integer i;

    // Always block triggered on the positive edge of the clock
    always @(posedge clk) begin
        // Step 2: Initial Loading Logic
        if (load) begin
            // Load the input data into the q register when load is high
            q <= data;
        end else begin
            // Step 3: Rule 90 Logic for State Transition
            // Compute the next state for each cell based on its neighbors
            // Fix: Use zero for the assumed boundaries
            next_q[0] <= 0 ^ q[1];        // Left boundary case with q[-1] assumed as 0
            next_q[511] <= q[510] ^ 0;    // Right boundary case with q[512] assumed as 0
            
            // Iterate over each cell (except boundaries) to compute the next state
            for (i = 1; i < 511; i = i + 1) begin
                next_q[i] <= q[i-1] ^ q[i+1];
            end
            
            // Step 4: State Update
            // Update q with the computed next state
            q <= next_q;
        end
    end

    // Step 5: Output Assignment
    // The q register is directly assigned to the output q
    // No additional logic needed since q is already declared as output reg
endmodule