module TopModule(
    input clk,             // Input clock
    input load,            // Input load signal
    input [511:0] data,    // 512-bit input data
    output reg [511:0] q   // 512-bit output q
);

    reg [511:0] current_state;  // Register to hold current state of cells
    reg [511:0] next_state;     // Register to hold next state of cells

    // Initialize the state registers to zero
    initial begin
        current_state = 512'b0;
        next_state = 512'b0;
    end

    always @(posedge clk) begin // Trigger on the positive edge of the clock
        if (load) begin
            // Load data into current state when load is high
            current_state <= data;
        end else begin
            // Compute the next state for each cell in the array
            // Handle boundary for the first cell
            next_state[0] <= 0 ^ current_state[1]; 
            // Handle boundary for the last cell
            next_state[511] <= current_state[510] ^ 0; 

            // Iterate over all other cells
            for (int i = 1; i < 511; i = i + 1) begin
                // XOR operation to compute next state
                next_state[i] <= current_state[i-1] ^ current_state[i+1];
            end

            // Update current state to the next state
            current_state <= next_state;
        end
    end

    // Assign the current state to the output q
    always @(posedge clk) begin
        q <= current_state;
    end

endmodule