module TopModule(
    input clk,
    input load,
    input [511:0] data,
    output [511:0] q
);

// Step 1: Define the module and its interface
// (Already done above)

// Step 2: Initialize the internal state
reg [511:0] state; // Internal state register

// Step 3: Handle the load input
reg [511:0] next_state; // Register to hold the next state
always @(posedge clk) begin
    // Step 3: Handle the load input
    // Fix: Check for load signal and update internal state
    if (load) begin
        // Load data into internal state register
        state <= data; // Fix: Use non-blocking assignment
    end else begin
        // Calculate next state
        next_state = calculate_next_state(state);
        // Update internal state register with next state
        state <= next_state; // Fix: Use non-blocking assignment
    end
end

// Step 4: Implement the Rule 90 logic
function [511:0] calculate_next_state;
input [511:0] current_state;
reg [511:0] next_state;

integer i;
begin
    for (i = 0; i < 512; i = i + 1) begin
        // Handle boundary conditions
        reg left, center, right;
        if (i == 0) begin
            left = 1'b0;
        end else begin
            left = current_state[i-1];
        end

        center = current_state[i];

        if (i == 511) begin
            right = 1'b0;
        end else begin
            right = current_state[i+1];
        end

        // Calculate next state using Rule 90
        // Fix: Use a temporary variable to store the next state of each cell
        reg temp;
        temp = left ^ center ^ right;
        next_state[i] = temp;
    end
    calculate_next_state = next_state;
end
endfunction

// Step 5: Update the internal state
// (Already done in Step 3)

// Step 6: Assign the output
assign q = state;

endmodule