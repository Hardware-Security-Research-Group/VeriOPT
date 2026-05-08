module TopModule (
    input clk,         // Clock signal
    input reset,       // Synchronous active high reset
    input [31:0] in,   // 32-bit input vector
    output reg [31:0] out // 32-bit output vector
);

// Step 2: Register Declarations
reg [31:0] prev_in;          // Register to store the previous state of 'in'
reg [31:0] change_detected;  // Register to capture changes from 1 to 0

// Step 3: Sequential Logic for Change Detection
always @(posedge clk) begin
    if (reset) begin
        // Step 5: Reset Logic - Ensure registers are reset synchronously
        prev_in <= 32'b0;
        change_detected <= 32'b0;
        out <= 32'b0;
    end else begin
        // Introduce a temporary register to store newly detected changes
        reg [31:0] new_changes = 32'b0;
        
        // Iterate through each bit of the 32-bit input vector 'in'
        integer i;
        for (i = 0; i < 32; i = i + 1) begin
            // Check if a bit changes from 1 to 0
            if (prev_in[i] == 1'b1 && in[i] == 1'b0) begin
                new_changes[i] = 1'b1; // Capture the change
            end
        end

        // Update change_detected only with new changes
        change_detected <= change_detected | new_changes;
        
        // Step 4: Update Output Logic - Assign change_detected to output
        out <= change_detected;
        
        // Update prev_in with the current state of 'in'
        prev_in <= in;
    end
end

endmodule