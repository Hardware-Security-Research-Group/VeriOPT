module TopModule(
    input clk,              // Clock input
    input reset,            // Synchronous active high reset input
    input [31:0] in,        // 32-bit input vector
    output reg [31:0] out   // 32-bit output vector
);

// Register to store the previous state of the input vector
reg [31:0] prev_in;

// Step 2: Register Initialization and Reset Logic
always @(posedge clk) begin
    if (reset) begin
        // Synchronous reset: initialize prev_in and out to 0
        prev_in <= 32'b0;
        out <= 32'b0;
    end else begin
        // Step 3: Change Detection Logic
        // Iterate over each bit of the input vector
        integer i;
        for (i = 0; i < 32; i = i + 1) begin
            // Detect a transition from 1 to 0
            if (prev_in[i] == 1'b1 && in[i] == 1'b0) begin
                out[i] <= 1'b1; // Capture the change in output
            end else begin
                // Fix: Maintain the output state if already set to 1
                out[i] <= out[i];
            end
        end
        
        // Update prev_in with the current state of the input
        prev_in <= in;
    end
end

endmodule