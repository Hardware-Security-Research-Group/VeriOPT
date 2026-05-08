module TopModule(
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);

    // Parameters
    localparam GRID_SIZE = 16;
    localparam BIT_WIDTH = 256;

    // State registers
    reg [BIT_WIDTH-1:0] state;
    reg [BIT_WIDTH-1:0] next_state;

    // Fix: Ensure the state is initialized to zero initially
    initial begin
        state = 0;
    end

    // Helper function to compute neighbors for a given cell
    function [3:0] count_neighbors;
        input integer row;
        input integer col;
        integer r, c;
        begin
            count_neighbors = 0;
            // Iterate over neighboring cells
            for (r = -1; r <= 1; r = r + 1) begin
                for (c = -1; c <= 1; c = c + 1) begin
                    if (!(r == 0 && c == 0)) begin
                        // Fix: Ensure toroidal wrapping with modulo arithmetic
                        integer wrapped_row = (row + r + GRID_SIZE) % GRID_SIZE;
                        integer wrapped_col = (col + c + GRID_SIZE) % GRID_SIZE;
                        if (state[wrapped_row * GRID_SIZE + wrapped_col]) begin
                            count_neighbors = count_neighbors + 1;
                        end
                    end
                end
            end
        end
    endfunction

    // Update the state on every clock cycle
    always @(posedge clk) begin
        if (load) begin
            // Fix: Properly initialize the state when 'load' is high
            state <= data;
        end else begin
            // Compute the next state for each cell
            integer row, col;
            for (row = 0; row < GRID_SIZE; row = row + 1) begin
                for (col = 0; col < GRID_SIZE; col = col + 1) begin
                    reg [3:0] num_neighbors;
                    // Fix: Correct neighbor counting using toroidal logic
                    num_neighbors = count_neighbors(row, col);

                    // Apply the rules of the game
                    if (num_neighbors == 3 || (state[row * GRID_SIZE + col] && num_neighbors == 2)) begin
                        next_state[row * GRID_SIZE + col] = 1;
                    end else begin
                        next_state[row * GRID_SIZE + col] = 0;
                    end
                end
            end

            // Update the state
            state <= next_state;
        end

        // Assign the current state to the output
        q <= state;
    end

endmodule