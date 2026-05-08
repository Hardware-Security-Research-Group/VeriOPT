module TopModule(
    input clk,
    input load,
    input [511:0] data,
    output [511:0] q
);

// Step 1: Declare the module and its ports (already done above)

// Step 2: Initialize the internal signals and registers
reg [511:0] q_reg; // register to store the current state of the cellular automaton
wire [511:0] q_next; // Declare q_next as a wire // FIX: Changed from reg to wire

// Step 3: Implement the load functionality
always @(posedge clk) begin
    // Step 3: Load the data into the q_reg when the load input is high
    if (load) begin
        q_reg <= data;
    end else begin
        // Step 6: Update the q_reg with the next state
        q_reg <= q_next;
    end
end

// Step 4: Implement the Rule 90 logic
assign q_next = {512{1'b0}}; // initialize q_next // FIX: Initialize q_next
for (genvar i = 0; i < 512; i++) begin
    // Calculate the next state of each cell based on the current state of its neighbors
    // Handle the boundary conditions
    if (i == 0) begin
        // Left boundary is always 0
        assign q_next[i] = q_reg[i] ^ q_reg[i+1]; // FIX: Update q_next based on q_reg
    end else if (i == 511) begin
        // Right boundary is always 0
        assign q_next[i] = q_reg[i-1] ^ q_reg[i]; // FIX: Update q_next based on q_reg
    end else begin
        // Normal cell
        assign q_next[i] = q_reg[i-1] ^ q_reg[i+1]; // FIX: Update q_next based on q_reg
    end
end

// Step 7: Assign the output
assign q = q_reg;

endmodule