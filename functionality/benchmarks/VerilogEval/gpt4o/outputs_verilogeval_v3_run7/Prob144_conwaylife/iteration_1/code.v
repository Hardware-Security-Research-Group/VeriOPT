module TopModule (
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);

    // Parameters for the grid dimensions
    parameter GRID_SIZE = 16;
    parameter TOTAL_CELLS = 256;

    // Registers to hold the current and next state of the grid
    reg [255:0] current_state;
    wire [255:0] next_state;

    // Step 2: State Initialization
    always @(posedge clk) begin
        if (load) begin
            // Substep 2.1: Initialize current_state with data when load is high
            current_state <= data;
        end else begin
            // Step 5: State Advancement
            // Substep 5.1: Update current_state with next_state at each clock cycle
            current_state <= next_state;
        end
    end

    // Step 3: Neighbour Counting and Step 4: State Update Logic
    // Generate the next state of the grid
    generate
        // Fix: Declare i and j as genvar for generate block
        genvar i, j;
        for (i = 0; i < GRID_SIZE; i = i + 1) begin: row
            for (j = 0; j < GRID_SIZE; j = j + 1) begin: col
                wire [3:0] neighbour_count;
                wire cell_state;

                // Count alive neighbours with toroidal wrapping
                assign neighbour_count = 
                    current_state[((i-1+GRID_SIZE)%GRID_SIZE)*GRID_SIZE + ((j-1+GRID_SIZE)%GRID_SIZE)] +
                    current_state[((i-1+GRID_SIZE)%GRID_SIZE)*GRID_SIZE + j] +
                    current_state[((i-1+GRID_SIZE)%GRID_SIZE)*GRID_SIZE + ((j+1)%GRID_SIZE)] +
                    current_state[i*GRID_SIZE + ((j-1+GRID_SIZE)%GRID_SIZE)] +
                    current_state[i*GRID_SIZE + ((j+1)%GRID_SIZE)] +
                    current_state[((i+1)%GRID_SIZE)*GRID_SIZE + ((j-1+GRID_SIZE)%GRID_SIZE)] +
                    current_state[((i+1)%GRID_SIZE)*GRID_SIZE + j] +
                    current_state[((i+1)%GRID_SIZE)*GRID_SIZE + ((j+1)%GRID_SIZE)];

                // Current cell state
                assign cell_state = current_state[i*GRID_SIZE + j];

                // Substep 4.1: Determine the next state based on the rules
                always @(*) begin
                    case (neighbour_count)
                        2: next_state[i*GRID_SIZE + j] = cell_state; // State does not change
                        3: next_state[i*GRID_SIZE + j] = 1'b1; // Cell becomes 1
                        default: next_state[i*GRID_SIZE + j] = 1'b0; // Cell becomes 0
                    endcase
                end
            end
        end
    endgenerate

    // Step 6: Output Assignment
    // Substep 6.1: Assign current_state to output q
    always @(*) begin
        q = current_state;
    end

endmodule