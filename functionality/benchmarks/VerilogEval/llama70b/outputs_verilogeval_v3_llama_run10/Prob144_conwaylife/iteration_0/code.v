// Step 1: Define the module and its ports
module TopModule(
    input clk,
    input load,
    input [255:0] data,
    output [255:0] q
);

// Step 2: Initialize the game state
reg [255:0] q_reg; // register to store the current state of the game
reg [255:0] next_q; // register to store the next state of the game

// Step 3: Define the game logic
// Function to calculate the number of neighbors for each cell
function [2:0] count_neighbors;
    input [7:0] x;
    input [7:0] y;
    reg [2:0] neighbors;
    begin
        neighbors = 0;
        for (int i = -1; i <= 1; i++) begin
            for (int j = -1; j <= 1; j++) begin
                if ((i == 0) && (j == 0)) begin
                    continue;
                end
                if (q_reg[((((x + i) % 16) * 16) + ((y + j) % 16))] == 1) begin
                    neighbors = neighbors + 1;
                end
            end
        end
        count_neighbors = neighbors;
    end
endfunction

// Step 4: Implement the neighbor counting function and game state update logic
always @(*) begin
    next_q = q_reg; // initialize next_q with the current state
    for (int i = 0; i < 16; i++) begin
        for (int j = 0; j < 16; j++) begin
            reg [2:0] neighbors;
            neighbors = count_neighbors(i, j); // count the neighbors for each cell
            if (q_reg[((i * 16) + j)] == 1) begin // if the cell is alive
                if ((neighbors < 2) || (neighbors > 3)) begin // if the cell has fewer than 2 or more than 3 neighbors
                    next_q[((i * 16) + j)] = 0; // the cell dies
                end
            end else begin // if the cell is dead
                if (neighbors == 3) begin // if the cell has exactly 3 neighbors
                    next_q[((i * 16) + j)] = 1; // the cell becomes alive
                end
            end
        end
    end
end

// Step 6: Update the game state on the positive edge of the clock
always @(posedge clk) begin
    if (load) begin // Step 7: Handle the load signal
        q_reg <= data; // load the input data into the game state
    end else begin
        q_reg <= next_q; // update the game state with the next state
    end
end

// Step 8: Output the game state
assign q = q_reg;

endmodule