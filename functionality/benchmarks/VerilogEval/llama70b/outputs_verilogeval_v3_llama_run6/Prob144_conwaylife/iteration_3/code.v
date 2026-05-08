module TopModule(
    input clk,
    input load,
    input [255:0] data,
    output [255:0] q
);

// Define constants for the grid size and game rules
parameter GRID_SIZE = 16;
parameter NEIGHBOR_THRESHOLD = 3;

// Step 1: Define the module interface
// Module name: TopModule
// Input ports: clk, load, data (256 bits)
// Output port: q (256 bits)

// Step 2: Initialize the grid
reg [255:0] grid;
// Initialize the grid with the input data when the load signal is high
always @(posedge clk) begin
    if (load) begin
        // Step 2: Initialize the grid with the input data
        grid <= data;
    end else begin
        // Update the grid state every clock cycle
        // This will be implemented in the next steps
    end
end

// Step 3: Calculate the number of neighbors for each cell
// and Step 4: Update the game state
// We will use a nested loop structure to iterate over the grid
// and calculate the number of neighbors for each cell
reg [255:0] next_grid;
always @(*) begin
    // Initialize the next_grid with the current grid state
    next_grid = grid;
    
    // Step 3: Calculate the number of neighbors for each cell
    // Iterate over the grid
    for (int i = 0; i < GRID_SIZE; i++) begin
        for (int j = 0; j < GRID_SIZE; j++) begin
            // Calculate the index of the current cell
            int index = i * GRID_SIZE + j;
            
            // Calculate the number of alive neighbors
            reg [3:0] neighbors;
            neighbors = 0;
            for (int x = -1; x <= 1; x++) begin
                for (int y = -1; y <= 1; y++) begin
                    // Skip the current cell
                    if (x == 0 && y == 0) continue;
                    
                    // Calculate the indices of the neighboring cells
                    // considering the toroid nature of the grid
                    int ni = (i + x + GRID_SIZE) % GRID_SIZE;
                    int nj = (j + y + GRID_SIZE) % GRID_SIZE;
                    
                    // Calculate the index of the neighboring cell
                    int neighbor_index = ni * GRID_SIZE + nj;
                    
                    // Increment the number of alive neighbors if the neighboring cell is alive
                    if (grid[neighbor_index]) neighbors += 1;
                end
            end
            
            // Update the state of the current cell based on the number of neighbors
            if (neighbors < 2 || neighbors > NEIGHBOR_THRESHOLD) begin
                // 0-1 neighbor or 4+ neighbors: Cell becomes 0
                next_grid[index] = 0;
            end else if (neighbors == NEIGHBOR_THRESHOLD) begin
                // 3 neighbors: Cell becomes 1
                next_grid[index] = 1;
            end else begin
                // 2 neighbors: Cell state does not change
                next_grid[index] = grid[index];
            end
        end
    end
end

// Step 5: Implement the sequential logic
// Update the grid state every clock cycle
always @(posedge clk) begin
    if (~load) begin
        // Update the grid state with the next_grid
        grid <= next_grid;
    end
end

// Step 6: Output the current game state
assign q = grid;

// Step 7: Handle the toroid nature of the grid
// This is already handled in the calculation of the neighboring cells

// Fix: Add comments to explain the logic behind the game state updates
// The game state is updated based on the number of alive neighbors
// If a cell has less than 2 or more than 3 alive neighbors, it becomes 0
// If a cell has 3 alive neighbors, it becomes 1
// If a cell has 2 alive neighbors, its state does not change

endmodule