// Step 1: Define the module interface
module TopModule(
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);

// Step 2: Initialize the game state
reg [255:0] grid;
always @(posedge clk) begin
    // Step 2a: Initialize q with the input data when the load signal is high
    if (load) begin
        q <= data;
    end else begin
        // Step 6: Update the game state
        q <= grid;
    end
end

// Step 3: Define the 16x16 grid
reg [15:0] grid_rows [15:0];

// Step 4: Implement the game logic
always @(*) begin
    // Initialize the grid_rows with the current state of q
    // FIX: Use a loop to iterate over the rows and extract the corresponding bits
    for (int i = 0; i < 16; i++) begin
        reg [15:0] row;
        for (int j = 0; j < 16; j++) begin
            // FIX: Avoid using part select expressions with non-constant MSB and LSB values
            row[j] <= q[i*16+j];
        end
        grid_rows[i] <= row;
    end

    // Apply the game rules to update the state of each cell
    for (int i = 0; i < 16; i++) begin
        for (int j = 0; j < 16; j++) begin
            // Calculate the number of alive neighbors
            reg [3:0] alive_neighbors;
            alive_neighbors <= 0;

            // Check all 8 neighbors
            for (int x = -1; x <= 1; x++) begin
                for (int y = -1; y <= 1; y++) begin
                    if ((x == 0) && (y == 0)) begin
                        // Skip the current cell
                    end else begin
                        // Calculate the neighbor's coordinates, considering the toroidal boundary conditions
                        reg [3:0] neighbor_x, neighbor_y;
                        if ((i + x) < 0) begin
                            neighbor_x <= 15;
                        end else if ((i + x) >= 16) begin
                            neighbor_x <= 0;
                        end else begin
                            neighbor_x <= i + x;
                        end

                        if ((j + y) < 0) begin
                            neighbor_y <= 15;
                        end else if ((j + y) >= 16) begin
                            neighbor_y <= 0;
                        end else begin
                            neighbor_y <= j + y;
                        end

                        // Check if the neighbor is alive
                        if (grid_rows[neighbor_x][neighbor_y] == 1'b1) begin
                            alive_neighbors <= alive_neighbors + 1'b1;
                        end
                    end
                end
            end

            // Update the cell's state based on the number of alive neighbors
            if ((alive_neighbors == 2'b00) || (alive_neighbors == 2'b01)) begin
                // Cell becomes 0
                grid[i*16+j] <= 1'b0;
            end else if (alive_neighbors == 2'b10) begin
                // Cell state does not change
                grid[i*16+j] <= grid_rows[i][j];
            end else if (alive_neighbors == 2'b11) begin
                // Cell becomes 1
                grid[i*16+j] <= 1'b1;
            end else begin
                // Cell becomes 0
                grid[i*16+j] <= 1'b0;
            end
        end
    end
end

endmodule