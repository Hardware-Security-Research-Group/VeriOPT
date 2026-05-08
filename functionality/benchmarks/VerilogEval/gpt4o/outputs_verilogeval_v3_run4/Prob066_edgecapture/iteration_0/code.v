module TopModule (
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);

// Step 2: Register Declaration
reg [31:0] prev_in;  // Register to store the previous state of input 'in'
reg [31:0] out_reg;  // Register to store the output 'out'

// Step 3: Sequential Logic for Detection and Capture
always @(posedge clk) begin
    // Substep 3a: Check if the reset signal is active
    if (reset) begin
        out_reg <= 32'b0;  // Reset the output register to 0
    end else begin
        // Substep 3b: Loop through each bit of 'in'
        integer i;
        for (i = 0; i < 32; i = i + 1) begin
            // Substep 3b1: Check if 'prev_in' is 1 and 'in' is 0
            if (prev_in[i] == 1'b1 && in[i] == 1'b0) begin
                // Substep 3b2: Set the corresponding bit in 'out_reg' to 1
                out_reg[i] <= 1'b1;
            end
        end
        // Update 'prev_in' with the current value of 'in'
        prev_in <= in;
    end
end

// Step 4: Output Assignment
assign out = out_reg;  // Assign the value of 'out_reg' to the output port 'out'

endmodule