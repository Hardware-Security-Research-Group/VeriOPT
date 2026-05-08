module TopModule (
    input wire clk,
    input wire load,
    input wire [511:0] data,
    output reg [511:0] q
);

    // State Storage
    reg [511:0] q_reg;  // Register to store the current state of cells

    // Change next_q from wire to reg to allow assignment in procedural block
    reg [511:0] next_q;  // Register to calculate the next state of cells

    integer i;  // Index for looping

    // Synchronous Load Logic and Update State
    always @(posedge clk) begin
        if (load) begin
            // Load the input data into q_reg when load is high
            q_reg <= data;
        end else begin
            // Update the state of q_reg based on the Rule 110 logic
            for (i = 0; i < 512; i = i + 1) begin
                // Apply Rule 110 to determine the next state for each cell
                if (i == 0) begin
                    // Handle left boundary condition where left neighbor is assumed to be 0
                    next_q[i] = (q_reg[1] & ~q_reg[0]) | (q_reg[1] & q_reg[0]);
                end else if (i == 511) begin
                    // Handle right boundary condition where right neighbor is assumed to be 0
                    next_q[i] = (q_reg[510] & ~q_reg[511]) | (~q_reg[510] & q_reg[511]);
                end else begin
                    // General case for cells with both neighbors within bounds
                    next_q[i] = (q_reg[i-1] & ~q_reg[i] & ~q_reg[i+1]) |
                                (~q_reg[i-1] & q_reg[i]) |
                                (~q_reg[i-1] & q_reg[i+1]);
                end
            end
            q_reg <= next_q;  // Update q_reg with the next state
        end
    end

    // Output Assignment
    assign q = q_reg;  // Continuously assign q_reg to the output q

endmodule