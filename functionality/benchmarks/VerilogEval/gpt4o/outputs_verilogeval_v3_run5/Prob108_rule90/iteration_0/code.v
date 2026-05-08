module TopModule(
    input clk,             // Step 1: Declare input clock
    input load,            // Step 1: Declare input load signal
    input [511:0] data,    // Step 1: Declare 512-bit input data
    output reg [511:0] q   // Step 1: Declare 512-bit output q
);

    reg [511:0] current_state;  // Step 2: Declare register to hold current state of cells
    reg [511:0] next_state;     // Step 2: Declare register to hold next state of cells

    always @(posedge clk) begin // Step 3: Trigger on the positive edge of the clock
        if (load) begin
            // Step 3a: If load is active, load data into current state
            current_state <= data;
        end else begin
            // Step 3b: Compute the next state for each cell in the array
            next_state[0] <= 0 ^ current_state[1]; // Boundary condition for first cell
            next_state[511] <= current_state[510] ^ 0; // Boundary condition for last cell

            // Iterate over all other cells
            for (int i = 1; i < 511; i = i + 1) begin
                next_state[i] <= current_state[i-1] ^ current_state[i+1];
            end

            // Step 3b: Update current state to the next state
            current_state <= next_state;
        end
    end

    // Step 4: Assign the current state to the output q
    always @(posedge clk) begin
        q <= current_state;
    end

endmodule