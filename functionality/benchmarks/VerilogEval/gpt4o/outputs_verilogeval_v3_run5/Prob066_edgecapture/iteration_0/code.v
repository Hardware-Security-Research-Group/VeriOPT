module TopModule (
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);

// Step 2: Register Declarations
reg [31:0] prev_in;   // Register to store previous state of the input vector
reg [31:0] out_reg;   // Register to hold the output value

// Step 3: Sequential Logic for Capturing Transitions
always @(posedge clk) begin
    // Reset Condition
    if (reset) begin
        out_reg <= 32'b0;   // Set output to 0 on reset
    end else begin
        // Transition Detection
        integer i;
        for (i = 0; i < 32; i = i + 1) begin
            // Check for transition from 1 to 0
            if (prev_in[i] == 1'b1 && in[i] == 1'b0) begin
                out_reg[i] <= 1'b1;  // Capture transition by setting output bit
            end
        end
        // Store the Current State
        prev_in <= in;  // Update prev_in with current in value
    end
end

// Step 4: Output Assignment
assign out = out_reg;  // Assign the value of out_reg to the output

endmodule