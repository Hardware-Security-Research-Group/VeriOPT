module TopModule (
    input wire clk,
    input wire load,
    input wire [255:0] data,
    output reg [255:0] q
);

// Parameters
parameter GRID_SIZE = 16;
parameter TOTAL_CELLS = 256;

// Registers to store the current and next state of the grid
reg [255:0] current_grid;
reg [255:0] next_grid;

// Helper function to count live neighbors
function [3:0] count_neighbors;
    input [255:0] grid;
    input integer row;
    input integer col;
    integer r, c;
    integer neighbor_row, neighbor_col;
    begin
        count_neighbors = 0;
        for (r = -1; r <= 1; r = r + 1) begin
            for (c = -1; c <= 1; c = c + 1) begin
                if (r != 0 || c != 0) begin // Exclude the cell itself
                    // Calculate wrapped indices for toroidal grid
                    neighbor_row = (row + r + GRID_SIZE) % GRID_SIZE;
                    neighbor_col = (col + c + GRID_SIZE) % GRID_SIZE;
                    // Check if neighbor is alive
                    if (grid[neighbor_row * GRID_SIZE + neighbor_col]) begin
                        count_neighbors = count_neighbors + 1; // Ensure correct syntax and begin block
                    end
                end
            end
        end
    end
endfunction

// Step 2: Load logic and initialization
always @(posedge clk) begin
    if (load) begin
        // Fix: Load data into current grid
        current_grid <= data;
    end else begin
        // Fix: Initialize next_grid to 0 before computation
        next_grid = 0;
        // Step 3-5: Calculate next grid state based on game rules
        integer row, col;
        for (row = 0; row < GRID_SIZE; row = row + 1) begin
            for (col = 0; col < GRID_SIZE; col = col + 1) begin
                reg [3:0] neighbors;
                neighbors = count_neighbors(current_grid, row, col);

                // Apply game rules
                if (neighbors < 2 || neighbors > 3) begin
                    next_grid[row * GRID_SIZE + col] = 0; // Ensure correct assignment syntax
                end else if (neighbors == 3) begin
                    next_grid[row * GRID_SIZE + col] = 1; // Ensure correct assignment syntax
                end else begin
                    next_grid[row * GRID_SIZE + col] = current_grid[row * GRID_SIZE + col]; // Ensure correct assignment syntax
                end
            end
        end

        // Step 5: Update current grid with next grid
        current_grid <= next_grid;
    end
end

// Step 6: Output assignment
always @(posedge clk) begin
    q <= current_grid; // Fix: Ensure q is updated with the current state
end

endmodule