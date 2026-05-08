module TopModule(
    input wire clk,             // Clock signal
    input wire load,            // Load signal to load initial data
    input wire [511:0] data,    // 512-bit data input
    output reg [511:0] q        // 512-bit output representing cell states
);

    // Registers to hold the current and next states of the cells
    reg [511:0] current_state;
    reg [511:0] next_state;

    // Step 2: Load the initial state when load is high
    always @(posedge clk) begin
        if (load) begin
            // Fix: Ensure loading of initial state from input data
            current_state <= data;
        end else begin
            // Fix: Correctly update current state with next state
            current_state <= next_state;
        end
    end

    // Step 3: Calculate next state using Rule 110
    always @(*) begin
        integer i;
        for (i = 0; i < 512; i = i + 1) begin
            // Fix: Handle left and right neighbor boundaries properly
            wire left = (i == 0) ? 1'b0 : current_state[i - 1];
            wire right = (i == 511) ? 1'b0 : current_state[i + 1];
            wire center = current_state[i];
            
            // Apply Rule 110
            // Fix: Ensure logic consistency and correct assignment syntax
            next_state[i] = (left & center & ~right) | 
                            (left & ~center & right) | 
                            (~left & center & right) | 
                            (~left & center & ~right);
        end
    end

    // Step 5: Output assignment
    always @(posedge clk) begin
        // Fix: Ensure output q reflects the current state
        q <= current_state;
    end

endmodule