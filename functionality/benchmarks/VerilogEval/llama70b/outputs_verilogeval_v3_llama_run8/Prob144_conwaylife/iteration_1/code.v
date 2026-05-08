// Step 1: Define the module and its interface
module TopModule(
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);

// Step 2: Initialize the grid and load the initial state
reg [255:0] q_reg; // internal register for q
always @(posedge clk) begin
    // Step 2: Load the initial state into q_reg at the next clock edge
    if (load) begin
        q_reg <= data;
    end else begin
        // Step 5: Update the grid state at each clock cycle
        q_reg <= calculate_next_state(q_reg);
    end
end

// Step 3: Implement the game logic
function [255:0] calculate_next_state;
input [255:0] current_state;
reg [255:0] next_state;
integer i, j;
begin
    next_state = current_state;
    for (i = 0; i < 16; i = i + 1) begin
        for (j = 0; j < 16; j = j + 1) begin
            integer cell_index = i * 16 + j;
            // Fix: Pass the current row and column to the count_neighbors function
            integer neighbors = count_neighbors(current_state, i, j);
            if (neighbors < 2 || neighbors > 3) begin
                next_state[cell_index] = 0;
            end else if (neighbors == 3) begin
                next_state[cell_index] = 1;
            end else begin
                next_state[cell_index] = current_state[cell_index];
            end
        end
    end
    calculate_next_state = next_state;
end
endfunction

// Step 4: Handle the toroidal boundary conditions
function integer count_neighbors;
input [255:0] current_state;
input integer row, col; // Fix: Add row and col as input parameters
integer i, j;
integer neighbors = 0;
begin
    for (integer x = -1; x <= 1; x = x + 1) begin
        for (integer y = -1; y <= 1; y = y + 1) begin
            if (x == 0 && y == 0) begin
                continue;
            end
            // Fix: Calculate the indices of the neighboring cells, taking into account the wrapping around the grid
            integer neighbor_row = (row + x + 16) % 16;
            integer neighbor_col = (col + y + 16) % 16;
            integer neighbor_index = neighbor_row * 16 + neighbor_col;
            if (current_state[neighbor_index]) begin
                neighbors = neighbors + 1;
            end
        end
    end
    count_neighbors = neighbors;
end
endfunction

// Step 6: Implement the sequential logic
always @(*) begin
    // Step 6: Update the q output with the new state of the grid
    q = q_reg;
end

endmodule