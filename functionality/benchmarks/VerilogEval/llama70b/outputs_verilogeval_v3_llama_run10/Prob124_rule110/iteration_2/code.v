module TopModule(
    input clk,
    input load,
    input [511:0] data,
    output reg [511:0] q
);

// Step 1: Define the Module Interface
// Module interface defined above

// Step 2: Initialize Registers for Cell States
reg [511:0] next_q; // Register to hold the next state of cells
// Initialize next_q with all zeros to ensure a known starting state
initial next_q = 512'b0;

// Step 3: Implement the Load Functionality
// Implement load functionality
always @(posedge clk) begin
    // Load data into q on the positive edge of load and clock
    if (load) begin
        // Update q with data when load is high
        q <= data;
    end else begin
        // Update q with the next state when load is low
        q <= next_q;
    end
end

// Step 4: Implement the Rule 110 Logic
// Apply Rule 110 logic to each cell
// Moved the logic inside the always @(posedge clk) block to update next_q synchronously with the clock
always @(posedge clk) begin
    if (!load) begin
        // Determine the next state of each cell based on the current state and its neighbors
        for (int i = 0; i < 512; i++) begin
            // Determine the left and right neighbors, considering boundary conditions
            reg left, center, right;
            if (i == 0) begin
                // Left boundary condition
                left = 1'b0;
            end else begin
                left = q[i-1];
            end
            
            center = q[i];
            
            if (i == 511) begin
                // Right boundary condition
                right = 1'b0;
            end else begin
                right = q[i+1];
            end
            
            // Apply Rule 110
            case ({left, center, right})
                3'b111: next_q[i] = 1'b0;
                3'b110: next_q[i] = 1'b1;
                3'b101: next_q[i] = 1'b1;
                3'b100: next_q[i] = 1'b0;
                3'b011: next_q[i] = 1'b1;
                3'b010: next_q[i] = 1'b1;
                3'b001: next_q[i] = 1'b1;
                3'b000: next_q[i] = 1'b0;
                default: next_q[i] = 1'bx; // Should not occur
            endcase
        end
    end
end

// Step 5: Update the Cell States
// Handled within the always @(posedge clk) block above

// Step 6: Output the Current State
// Output is implicitly handled by the module's output port declaration

// Step 7: Implement Boundary Conditions
// Boundary conditions handled within the Rule 110 logic implementation above

endmodule