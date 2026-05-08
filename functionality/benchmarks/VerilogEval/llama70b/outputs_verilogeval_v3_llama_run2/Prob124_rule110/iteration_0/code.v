// Step 1: Define the module and its ports
module TopModule(
    input clk,
    input load,
    input [511:0] data,
    output [511:0] q
);

// Step 2: Initialize the internal registers
reg [511:0] q_reg;

// Step 3: Define the next state logic for each cell
reg [511:0] next_state;

// Step 4: Implement the boundary conditions
always @(*) begin
    // Assume q[-1] and q[512] are both zero (off)
    for (int i = 0; i < 512; i++) begin
        if (i == 0) begin
            // For the first cell (i = 0)
            if (q_reg[0] == 1 && q_reg[1] == 1) next_state[0] = 0;
            else if (q_reg[0] == 1 && q_reg[1] == 0) next_state[0] = 1;
            else if (q_reg[0] == 0 && q_reg[1] == 1) next_state[0] = 1;
            else next_state[0] = 0;
        end else if (i == 511) begin
            // For the last cell (i = 511)
            if (q_reg[510] == 1 && q_reg[511] == 1) next_state[511] = 1;
            else if (q_reg[510] == 1 && q_reg[511] == 0) next_state[511] = 1;
            else if (q_reg[510] == 0 && q_reg[511] == 1) next_state[511] = 1;
            else next_state[511] = 0;
        end else begin
            // For other cells
            if (q_reg[i-1] == 1 && q_reg[i] == 1 && q_reg[i+1] == 1) next_state[i] = 0;
            else if (q_reg[i-1] == 1 && q_reg[i] == 1 && q_reg[i+1] == 0) next_state[i] = 1;
            else if (q_reg[i-1] == 1 && q_reg[i] == 0 && q_reg[i+1] == 1) next_state[i] = 1;
            else if (q_reg[i-1] == 1 && q_reg[i] == 0 && q_reg[i+1] == 0) next_state[i] = 0;
            else if (q_reg[i-1] == 0 && q_reg[i] == 1 && q_reg[i+1] == 1) next_state[i] = 1;
            else if (q_reg[i-1] == 0 && q_reg[i] == 1 && q_reg[i+1] == 0) next_state[i] = 1;
            else if (q_reg[i-1] == 0 && q_reg[i] == 0 && q_reg[i+1] == 1) next_state[i] = 1;
            else next_state[i] = 0;
        end
    end
end

// Step 5: Update the internal register
always @(posedge clk) begin
    // Step 7: Handle the load signal
    if (load) begin
        q_reg <= data;
    end else begin
        q_reg <= next_state;
    end
end

// Step 6: Assign the output
assign q = q_reg;

endmodule