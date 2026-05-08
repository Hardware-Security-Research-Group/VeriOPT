// Define the TopModule
module TopModule(
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);

// Step 1: Define the module interface
// The module interface has been defined above

// Step 2: Initialize the game state
reg [255:0] next_q;
always @(posedge clk) begin
    // Step 6: Handle the load signal
    if (load) begin
        // Load the input data into the q register
        q <= data;
    end else begin
        // Update the q register with the new state of the game
        q <= next_q;
    end
end

// Step 3: Define the game logic
// Function to calculate the number of neighbors for each cell
function [3:0] count_neighbors;
    input [255:0] state;
    input [7:0] row, col;
    reg [3:0] count;
    reg [7:0] row_n, col_n;

    // Fix: Input validation check to ensure that the input state is a valid 256-bit vector
    if (state[255:256] !== 256'b0) begin
        // Handle invalid input state
        count = 4'b0;
    end else begin
        count = 0;

        // Check all 8 neighboring cells
        for (int i = -1; i <= 1; i++) begin
            for (int j = -1; j <= 1; j++) begin
                if (i == 0 && j == 0) continue;

                row_n = (row + i) % 16;
                col_n = (col + j) % 16;

                // Check if the neighboring cell is alive
                if (state[row_n * 16 + col_n]) begin
                    count = count + 1;
                end
            end
        end

        // Fix: Ensure the count is within the valid range
        if (count > 4) count = 4;
    end

    // Debug statement to print out the values of the neighbors for each cell
    // $display("Count neighbors: row=%d, col=%d, count=%d", row, col, count);

    count_neighbors = count;
endfunction

// Step 4: Implement the toroidal grid
// Fix: Explicitly comment on the toroidal grid implementation
// The toroidal grid is implemented by using the modulo operator to wrap around the edges of the grid
// This ensures that cells on the edges of the grid have the correct number of neighbors

// Step 5: Update the game state
always @(*) begin
    // Initialize the next_q register
    // Fix: Initialize next_q with the current state of q
    next_q = q;

    // Update the state of each cell in the grid
    for (int i = 0; i < 16; i++) begin
        for (int j = 0; j < 16; j++) begin
            // Calculate the index of the current cell
            reg [7:0] index;
            index = i * 16 + j;

            // Calculate the number of neighbors for the current cell
            reg [3:0] neighbors;
            neighbors = count_neighbors(q, i, j);

            // Debug statement to print out the values of the neighbors for each cell
            // $display("Cell: row=%d, col=%d, neighbors=%d", i, j, neighbors);

            // Update the state of the current cell based on the number of neighbors
            if (neighbors <= 1) begin
                // 0-1 neighbor: Cell becomes 0
                next_q[index] = 1'b0;
            end else if (neighbors == 2) begin
                // 2 neighbors: Cell state does not change
                // Do nothing
            end else if (neighbors == 3) begin
                // 3 neighbors: Cell becomes 1
                next_q[index] = 1'b1;
            end else begin
                // 4+ neighbors: Cell becomes 0
                next_q[index] = 1'b0;
            end
        end
    end
end

// Step 7: Implement the sequential logic
// The sequential logic has been implemented in the always @(posedge clk) block above

endmodule