module TopModule (
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);

// Parameters
parameter GRID_SIZE = 16;
parameter TOTAL_CELLS = GRID_SIZE * GRID_SIZE;

// Registers and Wires
reg [255:0] q_reg; // Current state of the grid
wire [255:0] next_q; // Next state of the grid
reg [3:0] neighbour_count [0:255]; // Array to store neighbor counts

// State Initialization: Ensure proper initialization on load
always @(posedge clk) begin
    if (load)
        q_reg <= data; // Load data into q_reg if load is high
    else
        q_reg <= next_q; // Update q_reg with next state
end

// Neighbour Counting Logic: Fix toroidal wrapping and ensure accurate neighbor counting
integer i, j;
always @(*) begin
    for (i = 0; i < GRID_SIZE; i = i + 1) begin
        for (j = 0; j < GRID_SIZE; j = j + 1) begin
            // Calculate linear index for the 1D array representation
            integer idx = i * GRID_SIZE + j;
            // Initialize neighbour count
            neighbour_count[idx] = 0;
            
            // Check all 8 neighbors with toroidal wrapping
            neighbour_count[idx] = 
                q_reg[((i - 1 + GRID_SIZE) % GRID_SIZE) * GRID_SIZE + ((j - 1 + GRID_SIZE) % GRID_SIZE)] +
                q_reg[((i - 1 + GRID_SIZE) % GRID_SIZE) * GRID_SIZE + j] +
                q_reg[((i - 1 + GRID_SIZE) % GRID_SIZE) * GRID_SIZE + ((j + 1) % GRID_SIZE)] +
                q_reg[i * GRID_SIZE + ((j - 1 + GRID_SIZE) % GRID_SIZE)] +
                q_reg[i * GRID_SIZE + ((j + 1) % GRID_SIZE)] +
                q_reg[((i + 1) % GRID_SIZE) * GRID_SIZE + ((j - 1 + GRID_SIZE) % GRID_SIZE)] +
                q_reg[((i + 1) % GRID_SIZE) * GRID_SIZE + j] +
                q_reg[((i + 1) % GRID_SIZE) * GRID_SIZE + ((j + 1) % GRID_SIZE)];
        end
    end
end

// Update Logic: Apply rules for cell state transition
generate
    genvar idx;
    for (idx = 0; idx < TOTAL_CELLS; idx = idx + 1) begin : update_logic
        // Fix the logic for updating the cell state based on neighbor count
        assign next_q[idx] = (neighbour_count[idx] == 3) || 
                             ((q_reg[idx] == 1) && (neighbour_count[idx] == 2));
    end
endgenerate

// Output Assignment: Ensure q reflects the current grid state
always @(*) begin
    q = q_reg; // Assign current state to output q
end

endmodule