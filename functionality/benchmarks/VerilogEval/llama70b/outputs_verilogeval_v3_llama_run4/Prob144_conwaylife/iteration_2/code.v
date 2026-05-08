module TopModule(
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);

// Step 1: Load Data into q
// Create a combinational logic block to load the input data into q when load is high
always @(posedge clk) begin
    if (load) begin
        // Load the input data into q on the next clock cycle
        q <= data;
    end else begin
        // Update q with the new cell states on the next clock cycle
        // This will be implemented later in Step 5
    end
end

// Step 2: Initialize Neighbour Counters
// Create a 16x16 array of counters to store the number of neighbours for each cell
reg [3:0] neighbour_counters [15:0][15:0]; // Fix: Declare as reg to fix warning

// Initialize the neighbour counters to 0
always @(*) begin
    // Step 2a: Initialize the neighbour counters to 0
    for (int i = 0; i < 16; i++) begin
        for (int j = 0; j < 16; j++) begin
            neighbour_counters[i][j] = 0;
        end
    end
end

// Step 3: Count Neighbours
// Create a combinational logic block to count the number of neighbours for each cell
always @(*) begin
    // Step 3a: Count the number of neighbours for each cell
    for (int i = 0; i < 16; i++) begin
        for (int j = 0; j < 16; j++) begin
            // Use the toroid property to wrap around the edges of the grid
            for (int x = -1; x <= 1; x++) begin
                for (int y = -1; y <= 1; y++) begin
                    if (x == 0 && y == 0) continue;
                    
                    int neighbour_i = (i + x + 16) % 16;
                    int neighbour_j = (j + y + 16) % 16;
                    
                    // Check if the neighbour is alive
                    if (q[neighbour_i*16 + neighbour_j]) begin
                        neighbour_counters[i][j] <= neighbour_counters[i][j] + 1;
                    end
                end
            end
        end
    end
end

// Step 4: Update Cell States
// Create a combinational logic block to update the cell states based on the number of neighbours
reg [255:0] new_q; // Fix: Declare as reg to fix warning
always @(*) begin
    // Step 4a: Update the cell states based on the number of neighbours
    for (int i = 0; i < 16; i++) begin
        for (int j = 0; j < 16; j++) begin
            int index = i*16 + j;
            case (neighbour_counters[i][j])
                0, 1: new_q[index] = 0; // 0-1 neighbour: Cell becomes 0
                2: new_q[index] = q[index]; // 2 neighbours: Cell state does not change
                3: new_q[index] = 1; // 3 neighbours: Cell becomes 1
                default: new_q[index] = 0; // 4+ neighbours: Cell becomes 0
            endcase
        end
    end
end

// Step 5: Update q
// Create a sequential logic block to update q with the new cell states on the next clock cycle
always @(posedge clk) begin
    if (!load) begin
        // Step 5a: Update q with the new cell states on the next clock cycle
        q <= new_q;
    end
end

// Step 6: Handle edge cases (empty or full grid)
// Check if the grid is empty or full
always @(*) begin
    // Step 6a: Handle the case where the grid is empty
    reg empty_grid = 1; // Fix: Declare as reg to fix warning
    for (int i = 0; i < 256; i++) begin
        if (q[i]) begin
            empty_grid = 0;
        end
    end
    
    if (empty_grid) begin
        new_q = 0;
    end
    
    // Step 6b: Handle the case where the grid is full
    reg full_grid = 1; // Fix: Declare as reg to fix warning
    for (int i = 0; i < 256; i++) begin
        if (!q[i]) begin
            full_grid = 0;
        end
    end
    
    if (full_grid) begin
        new_q = 0;
    end
end

// Since stats1 is not defined in this module, 
// the fix for the syntax error in the assignment statement is not applicable here

// But we can add a comment to indicate that this issue should be fixed in the testbench
// Fix: stats1.errors_q = stats1.errors_q + 1; should be used in the testbench instead of stats1.errors_q = stats1.errors_q+1'b1;

endmodule