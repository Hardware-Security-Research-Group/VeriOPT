module TopModule (
    input clk,
    input load,
    input [255:0] data,
    output [255:0] q
);

    // Parameter for grid size
    parameter GRID_SIZE = 16;
    
    // Register to hold the current state of the grid
    reg [255:0] q_reg;
    
    // Wire to compute the next state of the grid
    wire [255:0] q_next;
    
    // 2D array representation of the grid for convenience
    wire [GRID_SIZE-1:0] grid[GRID_SIZE-1:0];
    wire [GRID_SIZE-1:0] next_grid[GRID_SIZE-1:0];
    
    // Assign current grid state from 1D to 2D
    genvar i, j;
    generate
        for (i = 0; i < GRID_SIZE; i = i + 1) begin : gen_row
            for (j = 0; j < GRID_SIZE; j = j + 1) begin : gen_col
                assign grid[i][j] = q_reg[i*GRID_SIZE + j];
            end
        end
    endgenerate
    
    // Load logic: Load data into q_reg when load is high
    always @(posedge clk) begin
        if (load) begin
            q_reg <= data;
        end else begin
            q_reg <= q_next;
        end
    end
    
    // Function to compute the toroidal index
    // Fix: Use modulo operation to handle negative indices
    function [4:0] toroidal_index;
        input integer index;
        begin
            toroidal_index = (index + GRID_SIZE) % GRID_SIZE;
        end
    endfunction
    
    // Calculate next state for each cell
    generate
        for (i = 0; i < GRID_SIZE; i = i + 1) begin : gen_row_next
            for (j = 0; j < GRID_SIZE; j = j + 1) begin : gen_col_next
                // Count alive neighbors
                integer ni, nj;
                reg [3:0] neighbors;
                always @(*) begin
                    neighbors = 0;
                    for (ni = -1; ni <= 1; ni = ni + 1) begin
                        for (nj = -1; nj <= 1; nj = nj + 1) begin
                            if (ni != 0 || nj != 0) begin
                                // Fix: Ensure correct toroidal wrap-around
                                neighbors = neighbors + grid[toroidal_index(i+ni)][toroidal_index(j+nj)];
                            end
                        end
                    end
                    
                    // State update logic based on neighbor count
                    // Fix: Ensure correct state transition rules are followed
                    if (neighbors == 3) begin
                        next_grid[i][j] = 1;
                    end else if (neighbors == 2) begin
                        next_grid[i][j] = grid[i][j];
                    end else begin
                        next_grid[i][j] = 0;
                    end
                end
            end
        end
    endgenerate
    
    // Assign next grid state from 2D to 1D
    generate
        for (i = 0; i < GRID_SIZE; i = i + 1) begin : gen_row_assign
            for (j = 0; j < GRID_SIZE; j = j + 1) begin : gen_col_assign
                assign q_next[i*GRID_SIZE + j] = next_grid[i][j];
            end
        end
    endgenerate
    
    // Output assignment
    assign q = q_reg;

endmodule