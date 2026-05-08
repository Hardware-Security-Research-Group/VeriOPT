module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output reg [31:0] out
);

    // Step 2: Register Declaration
    reg [31:0] out_reg;  // Register to hold the output value
    reg [31:0] in_reg;   // Register to hold the previous input state

    // Step 3: Sequential Logic for State Capture
    always @(posedge clk) begin
        // Fix: Ensure reset is synchronous
        if (reset) begin
            out_reg <= 32'b0;  // Reset the output register to 0
        end else begin
            // Fix: Maintain detected transitions until reset using OR operation
            out_reg <= out_reg | (~in & in_reg);  // Set bits where a transition from 1 to 0 is detected
        end

        // Step 4: Update Previous State
        in_reg <= in;  // Update the in_reg with the current input value
    end

    // Step 5: Output Assignment
    always @(*) begin
        out = out_reg;  // Assign the value of out_reg to the output
    end

endmodule