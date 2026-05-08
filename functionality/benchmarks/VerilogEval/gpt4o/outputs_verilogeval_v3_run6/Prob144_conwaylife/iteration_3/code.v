module TopModule (
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);

// Internal register to hold the current state of the grid
reg [255:0] current_state;

// Step 3: Load Initial State
always @(posedge clk) begin
    if (load) begin
        // If load is high, load the 'data' into the 'current_state'
        current_state <= data;
    end else begin
        // Step 5: Update State
        // Compute the next state based on the game rules
        current_state <= calculate_next_state(current_state);
    end
end

// Helper function to calculate the next state
function [255:0] calculate_next_state;
    input [255:0] state;
    integer x, y;
    integer neighbors;
    reg [255:0] next_state;
begin
    // Initialize the next state
    next_state = 256'b0;
    
    // Iterate over the 16x16 grid
    for (x = 0; x < 16; x = x + 1) begin
        for (y = 0; y < 16; y = y + 1) begin
            // Calculate the number of neighbors
            neighbors = count_neighbors(state, x, y);

            // Apply game rules to determine the next state
            if (neighbors == 3 || (neighbors == 2 && state[x * 16 + y])) begin
                next_state[x * 16 + y] = 1'b1;
            end else begin
                next_state[x * 16 + y] = 1'b0;
            end
        end
    end

    // Return the computed next state
    calculate_next_state = next_state;
end
endfunction

// Helper function to count the number of neighbors for a given cell
function integer count_neighbors;
    input [255:0] state;
    input [3:0] x, y;
    integer nx, ny;
    integer count;
begin
    count = 0;
    // Iterate over the 3x3 neighborhood
    for (nx = -1; nx <= 1; nx = nx + 1) begin
        for (ny = -1; ny <= 1; ny = ny + 1) begin
            if (!(nx == 0 && ny == 0)) begin
                // Fix: Use toroidal wrapping for the grid, correct modulo operation
                if (state[(((x + nx + 16) % 16) * 16) + ((y + ny + 16) % 16)]) begin
                    count = count + 1;
                end
            end
        end
    end
    // Return the neighbor count
    count_neighbors = count;
end
endfunction

// Step 6: Assign Output
// Continuously assign the current state to the output 'q'
always @(*) begin
    q = current_state;
end

endmodule