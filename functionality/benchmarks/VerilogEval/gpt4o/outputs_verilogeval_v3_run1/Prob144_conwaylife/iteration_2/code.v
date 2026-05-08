module TopModule (
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);

    // Parameters
    parameter GRID_SIZE = 16;
    parameter STATE_WIDTH = 256;

    // Registers
    reg [STATE_WIDTH-1:0] q_reg, q_next;

    // Wires for neighbor count
    wire [3:0] neighbors_count [GRID_SIZE-1:0][GRID_SIZE-1:0];

    // Loop variables for neighbor calculation
    integer k, l; // Declare only k and l as integer for non-generate loops

    // Step 1: Load Logic
    always @(posedge clk) begin
        if (load) begin
            // Load the input data into the current state register
            q_reg <= data;
        end else begin
            // Update the current state to the next state
            q_reg <= q_next;
        end
        // Output the current state
        q <= q_reg;
    end

    // Step 2: Neighbor Calculation
    generate
        genvar i, j; // Declare i and j as genvars for generate loops
        for (i = 0; i < GRID_SIZE; i = i + 1) begin : ROW_LOOP
            for (j = 0; j < GRID_SIZE; j = j + 1) begin : COL_LOOP

                reg [3:0] count;
                always @(*) begin
                    count = 0;
                    // Fix: Correct the neighbor wrapping using modulo for indexing
                    for (k = -1; k <= 1; k = k + 1) begin
                        for (l = -1; l <= 1; l = l + 1) begin
                            if (!(k == 0 && l == 0)) begin
                                // Calculate wrapped indices for toroidal grid
                                integer wrapped_i = (i + GRID_SIZE + k) % GRID_SIZE;
                                integer wrapped_j = (j + GRID_SIZE + l) % GRID_SIZE;
                                if (q_reg[(wrapped_i * GRID_SIZE) + wrapped_j]) begin
                                    count = count + 1;
                                end
                            end
                        end
                    end
                end

                assign neighbors_count[i][j] = count;
            end
        end
    endgenerate

    // Step 3: State Update Logic
    always @(*) begin
        integer row, col; // Declare separate integer variables for procedural loops
        for (row = 0; row < GRID_SIZE; row = row + 1) begin
            for (col = 0; col < GRID_SIZE; col = col + 1) begin
                case (neighbors_count[row][col])
                    4'd2: q_next[row * GRID_SIZE + col] = q_reg[row * GRID_SIZE + col]; // Retain current state
                    4'd3: q_next[row * GRID_SIZE + col] = 1'b1; // Cell becomes alive
                    default: q_next[row * GRID_SIZE + col] = 1'b0; // Cell becomes dead
                endcase
            end
        end
    end

endmodule