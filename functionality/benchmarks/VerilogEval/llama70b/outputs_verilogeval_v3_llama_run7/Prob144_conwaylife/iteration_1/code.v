// Step 1: Define the module interface
module TopModule(
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);

// Step 2: Initialize the grid state
reg [255:0] q_reg = 0; // Initialize q_reg to zero
always @(posedge clk) begin
    // Step 2: Load the initial state into q when the load signal is high
    if (load) begin
        q_reg <= data;
    end
    // Step 5: Update the grid state q every clock cycle based on the game logic
    else begin
        q_reg <= update_grid(q_reg);
    end
end

// Step 3: Define the grid structure
function [255:0] update_grid;
    input [255:0] q_in;
    reg [255:0] q_out;
    reg [3:0] neighbors;
    integer i, j;
    begin
        // Iterate over each cell in the grid
        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                // Calculate the index of the current cell
                integer index = (i * 16) + j;
                // Step 4: Count the number of alive neighbors for each cell
                neighbors = count_neighbors(q_in, i, j);
                // Step 5: Update the state of each cell based on the game rules
                if (neighbors == 0 || neighbors == 1) begin
                    // Fix: Access the bit at the correct index
                    q_out[index] = 0;
                end
                else if (neighbors == 2) begin
                    // Fix: Access the bit at the correct index
                    q_out[index] = q_in[index];
                end
                else if (neighbors == 3) begin
                    // Fix: Access the bit at the correct index
                    q_out[index] = 1;
                end
                else begin
                    // Fix: Access the bit at the correct index
                    q_out[index] = 0;
                end
            end
        end
        return q_out;
    end
endfunction

// Step 4: Implement the neighbor counting logic
function [3:0] count_neighbors;
    input [255:0] q_in;
    input [7:0] i, j;
    reg [3:0] neighbors;
    integer x, y;
    begin
        neighbors = 0;
        // Count the number of alive neighbors for each cell
        for (x = -1; x <= 1; x = x + 1) begin
            for (y = -1; y <= 1; y = y + 1) begin
                if (x == 0 && y == 0) begin
                    // Do not count the cell itself as a neighbor
                    continue;
                end
                // Calculate the indices of the neighboring cells
                integer ni = (i + x + 16) % 16;
                integer nj = (j + y + 16) % 16;
                integer neighbor_index = (ni * 16) + nj;
                // Check if the neighboring cell is alive
                // Fix: Access the bit at the correct index
                if (q_in[neighbor_index]) begin
                    neighbors = neighbors + 1;
                end
            end
        end
        return neighbors;
    end
endfunction

// Step 6: Implement the sequential logic
always @(posedge clk) begin
    q <= q_reg;
end

endmodule