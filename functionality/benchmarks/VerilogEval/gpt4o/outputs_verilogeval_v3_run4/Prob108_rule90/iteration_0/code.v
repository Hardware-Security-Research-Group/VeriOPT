module TopModule (
    input clk,          // Clock input
    input load,         // Load signal
    input [511:0] data, // 512-bit data input
    output [511:0] q    // 512-bit state output
);

    // Register to store the current state of the 512 cells
    reg [511:0] q_reg;

    // Wire to calculate the next state of the 512 cells
    wire [511:0] next_q;

    // Implementation Step 1: Module Declaration
    // (Already done in the header)

    // Implementation Step 2: State Loading Logic
    always @(posedge clk) begin
        if (load) begin
            // Load initial state from data when load is high
            q_reg <= data;
        end else begin
            // Implementation Step 4: Update State Logic
            // Update q_reg with next_q on positive edge of the clock
            q_reg <= next_q;
        end
    end

    // Implementation Step 3: Next State Calculation
    genvar i;
    generate
        for (i = 0; i < 512; i = i + 1) begin : rule_90_logic
            if (i == 0) begin
                // Handle left boundary: Assume q[-1] = 0
                assign next_q[i] = 0 ^ q_reg[i + 1];
            end else if (i == 511) begin
                // Handle right boundary: Assume q[512] = 0
                assign next_q[i] = q_reg[i - 1] ^ 0;
            end else begin
                // General case for Rule 90
                assign next_q[i] = q_reg[i - 1] ^ q_reg[i + 1];
            end
        end
    endgenerate

    // Implementation Step 5: Output Assignment
    // Assign q to q_reg to reflect the current state
    assign q = q_reg;

endmodule