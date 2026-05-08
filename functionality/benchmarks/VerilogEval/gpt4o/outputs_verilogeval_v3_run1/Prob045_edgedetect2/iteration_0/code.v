module TopModule (
    input clk,
    input [7:0] in,
    output reg [7:0] anyedge
);

    // Step 2: Declare Internal Registers
    reg [7:0] prev_in; // Register to store the previous state of input

    // Step 3: Edge Detection Logic
    always @(posedge clk) begin
        // Substep 3a: Capture Previous State
        prev_in <= in; // Store current input state for next cycle comparison

        // Substep 3b: Detect Transitions
        anyedge <= (in ^ prev_in); // XOR operation to detect any change in each bit
    end

    // Step 4: Assign Output
    // The output 'anyedge' is directly assigned through the always block
endmodule