module TopModule(
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);

    // Parameters
    parameter GRID_SIZE = 16;
    parameter TOTAL_CELLS = 256;

    // Registers to hold the current and next states of the grid
    reg [GRID_SIZE-1:0] grid [GRID_SIZE-1:0];
    reg [GRID_SIZE-1:0] next_grid [GRID_SIZE-1:0];
    
    integer i, j, ni, nj; // Loop variables

    // Step 1: Initialize the grid from the 256-bit input data when load is high
    always @(posedge clk) begin
        if (load) begin
            for (i = 0; i < GRID_SIZE; i = i + 1) begin
                grid[i] <= data[i*GRID_SIZE +: GRID_SIZE];
            end
        end else begin
            // Step 3: Update the current grid to the next state
            for (i = 0; i < GRID_SIZE; i = i + 1) begin
                grid[i] <= next_grid[i];
            end
        end
    end

    // Step 2: Compute the next state of the grid based on the current state
    always @(posedge clk) begin
        for (i = 0; i < GRID_SIZE; i = i + 1) begin
            for (j = 0; j < GRID_SIZE; j = j + 1) begin
                integer alive_neighbors = 0;

                // Check all 8 neighbors, wrapping around edges
                for (ni = i-1; ni <= i+1; ni = ni + 1) begin
                    for (nj = j-1; nj <= j+1; nj = nj + 1) begin
                        if (ni != i || nj != j) begin
                            // Wrap around using modulus for toroidal behavior
                            if (grid[(ni + GRID_SIZE) % GRID_SIZE][(nj + GRID_SIZE) % GRID_SIZE])
                                alive_neighbors = alive_neighbors + 1;
                        end
                    end
                end

                // Step 2: Apply the rules of the game
                if (alive_neighbors < 2 || alive_neighbors > 3) begin
                    next_grid[i][j] = 0;
                end else if (alive_neighbors == 3) begin
                    next_grid[i][j] = 1;
                end else begin
                    next_grid[i][j] = grid[i][j];
                end
            end
        end
    end

    // Step 4: Concatenate the grid rows into a single 256-bit output
    always @(*) begin
        for (i = 0; i < GRID_SIZE; i = i + 1) begin
            q[i*GRID_SIZE +: GRID_SIZE] = grid[i];
        end
    end

endmodule