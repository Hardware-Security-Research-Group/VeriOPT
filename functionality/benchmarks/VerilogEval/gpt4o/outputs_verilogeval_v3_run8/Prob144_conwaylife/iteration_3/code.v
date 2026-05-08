module TopModule (
    input wire clk,
    input wire load,
    input wire [255:0] data,
    output reg [255:0] q
);

    // Parameters for grid size
    parameter GRID_SIZE = 16;
    parameter CELL_COUNT = 256;

    // Registers to hold the current and next state of the grid
    reg [CELL_COUNT-1:0] q_reg, q_next;

    // Calculate the index for accessing grid cells
    function [7:0] calc_index(input [4:0] row, input [4:0] col);
        begin
            // Ensure correct wrap-around using modulo operation
            calc_index = ((row % GRID_SIZE) * GRID_SIZE) + (col % GRID_SIZE);
        end
    endfunction

    // Count the number of live neighbors for a given cell
    function [3:0] count_neighbors(input [4:0] row, input [4:0] col);
        integer i, j;
        reg [3:0] count;
        begin
            count = 0;
            for (i = -1; i <= 1; i = i + 1) begin
                for (j = -1; j <= 1; j = j + 1) begin
                    if (!(i == 0 && j == 0)) begin
                        // Corrected wrap-around logic for neighbor counting
                        if (q_reg[calc_index((row + i + GRID_SIZE) % GRID_SIZE, (col + j + GRID_SIZE) % GRID_SIZE)]) begin
                            count = count + 1;
                        end
                    end
                end
            end
            count_neighbors = count;
        end
    endfunction

    // Update the grid state based on the rules of the game
    integer r, c;
    always @* begin
        // Iterate over each cell in the grid
        for (r = 0; r < GRID_SIZE; r = r + 1) begin
            for (c = 0; c < GRID_SIZE; c = c + 1) begin
                // Get the number of neighbors for the current cell
                case (count_neighbors(r, c))
                    4'b0010: q_next[calc_index(r, c)] = q_reg[calc_index(r, c)]; // 2 neighbors
                    4'b0011: q_next[calc_index(r, c)] = 1; // 3 neighbors
                    default: q_next[calc_index(r, c)] = 0; // 0-1 or 4+ neighbors
                endcase
            end
        end
    end

    // Sequential logic to update the current state or load initial state
    always @(posedge clk) begin
        if (load) begin
            // Load initial state
            q_reg <= data;
            q <= data; // Immediately reflect loaded state to output
        end else begin
            // Update to the next state
            q_reg <= q_next;
            q <= q_next; // Ensure output is updated synchronously
        end
    end

endmodule