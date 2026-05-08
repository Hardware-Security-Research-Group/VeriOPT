module TopModule (
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);

    // Registers to hold current and next state of the grid
    reg [255:0] q_reg, q_next;

    // Variables for iteration and neighbor counting
    integer i, j, count;

    // State Storage: Initial assignment of q_reg
    initial begin
        q_reg = 256'b0;
    end

    // Always block to handle loading and state updating
    always @(posedge clk) begin
        // Step 3: Load data into q_reg if load is high
        if (load) begin
            q_reg <= data;
        end else begin
            // Step 4: Calculate game logic for each cell
            for (i = 0; i < 16; i = i + 1) begin
                for (j = 0; j < 16; j = j + 1) begin
                    // Count the number of live neighbors (toroidal wrap)
                    count = 0;
                    count = count + q_reg[((i-1+16)%16)*16 + ((j-1+16)%16)];
                    count = count + q_reg[((i-1+16)%16)*16 + (j)];
                    count = count + q_reg[((i-1+16)%16)*16 + ((j+1)%16)];
                    count = count + q_reg[(i)*16 + ((j-1+16)%16)];
                    count = count + q_reg[(i)*16 + ((j+1)%16)];
                    count = count + q_reg[((i+1)%16)*16 + ((j-1+16)%16)];
                    count = count + q_reg[((i+1)%16)*16 + (j)];
                    count = count + q_reg[((i+1)%16)*16 + ((j+1)%16)];
                    
                    // Step 4: Determine the next state based on the neighbor count
                    if (count == 2)
                        q_next[i*16 + j] = q_reg[i*16 + j]; // No change
                    else if (count == 3)
                        q_next[i*16 + j] = 1; // Cell becomes alive
                    else
                        q_next[i*16 + j] = 0; // Cell becomes dead
                end
            end
            // Step 5: Update q_reg with computed next state q_next
            q_reg <= q_next;
        end
    end

    // Step 6: Assign the current state q_reg to the output q
    always @(*) begin
        q = q_reg;
    end

endmodule