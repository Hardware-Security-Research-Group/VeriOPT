module TopModule(
    input clk,
    input load,
    input [511:0] data,
    output [511:0] q
);

// Step 1: Declare the module and its ports (already done above)

// Step 2: Initialize the internal signals and registers
reg [511:0] q_reg; // register to store the current state of the cellular automaton
reg [511:0] q_next; // Declare q_next as a reg instead of a wire // FIX: Changed from wire to reg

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
always @(posedge clk) begin // FIX: Changed from @(*) to @(posedge clk) to synchronize with clock
    // Initialize q_next with the current state of q_reg
    q_next = q_reg; 
    for (int i = 0; i < 512; i++) begin
        // Step 4: Calculate the next state of each cell based on the current state of its neighbors
        // Step 5: Handle the boundary conditions
        if (i == 0) begin
            // Left boundary is always  q_next[i] = q_reg[i] ^ q_reg[i+1];
        end else if (i == 511) begin
            // Right boundary is always 0
            q_next[i] = q_reg[i-1] ^ q_reg[i];
        end else begin
            // Normal cell
            q_next[i] = q_reg[i-1] ^ q_reg[i+1];
        end
    end
    // $display("q_next = %h", q_next); // DEBUG: Print q_next for debugging purposes
end

// Step 7: Assign the output
assign q = q_reg;

endmodule