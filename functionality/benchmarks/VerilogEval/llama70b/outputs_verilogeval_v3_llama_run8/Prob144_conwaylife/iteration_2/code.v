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
    // Fix: Load the initial state into q_reg only when load is high
    if (load) begin
        q_reg <= data;
    end else begin
        // Fix: Update q_reg with the next state only when load is low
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
            integer index = i * 16 + j;
            // Fix: Calculate the number of neighbors for each cell
            integer neighbors = count_neighbors(current_state, i, j);
            // Fix: Update the state of each cell based on the rules of the game
            if (current_state[index] == 1) begin
                if (neighbors < 2 || neighbors > 3) begin
                    next_state[index] = 0;
                end else begin
                    next_state[index] = 1;
                end
            end else begin
                if (neighbors == 3) begin
                    next_state[index] = 1;
                end else begin
                    next_state[index] = 0;
                end
            end
        end
    end
    calculate_next_state = next_state;
end
endfunction

// Step 4: Handle the toroidal boundary conditions
function integer count_neighbors;
input [255:0] current_state;
input integer row, col;
integer neighbors = 0;
begin
    for (integer x = -1; x <= 1; x = x + 1) begin
        for (integer y = -1; y <= 1; y = y + 1) begin
            if (x == 0 && y == 0) begin
                continue;
            end
            // Fix: Calculate the indices of the neighboring cells, taking into account the wrapping around the grid
            integer r = (row + x + 16) % 16;
            integer c = (col + y + 16) % 16;
            integer index = r * 16 + c;
            if (current_state[index]) begin
                neighbors = neighbors + 1;
            end
        end
    end
    count_neighbors = neighbors;
end
endfunction

// Step 6: Implement the sequential logic
always @(*) begin
    // Fix: Update the q output with the new state of the grid
    q = q_reg;
end

endmodule