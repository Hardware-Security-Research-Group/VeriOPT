module TopModule (
    input wire clk,
    input wire load,
    input wire [511:0] data,
    output reg [511:0] q
);

// Internal register to hold the current state of the cellular automaton
reg [511:0] current_state;

// Wire to calculate the next state based on Rule 90
wire [511:0] next_state;

// Step 3: Combinational Logic for Next State Calculation
genvar i;
generate
    for (i = 0; i < 512; i = i + 1) begin : rule90_logic
        wire left_neighbor, right_neighbor;

        // Determine the left neighbor with boundary condition
        assign left_neighbor = (i == 0) ? 1'b0 : current_state[i-1];

        // Determine the right neighbor with boundary condition
        assign right_neighbor = (i == 511) ? 1'b0 : current_state[i+1];

        // Calculate next state using XOR of left and right neighbors
        assign next_state[i] = left_neighbor ^ right_neighbor;
    end
endgenerate

// Step 4: Sequential Logic for State Update
always @(posedge clk) begin
    if (load) begin
        // Load the state with input data when load is high
        current_state <= data;
    end else begin
        // Update the current state to the next state on each clock cycle
        current_state <= next_state;
    end
end

// Step 5: Output Assignment
// Assign the current state to output q
always @(posedge clk) begin
    q <= current_state;
end

endmodule