module TopModule (
    input clk,                  // Step 1: Module Declaration - Define input clk
    input [7:0] in,             // Step 1: Module Declaration - Define 8-bit input vector in
    output reg [7:0] anyedge    // Step 1: Module Declaration - Define 8-bit output vector anyedge
);

    reg [7:0] prev_in;          // Step 2: Register to Hold Previous State - Define prev_in to store previous input state

    // Step 3: Edge Detection Logic
    always @(posedge clk) begin
        // Compare current input with previous input to detect edges
        anyedge <= in ^ prev_in; // XOR operation to detect any changes (edges) between current and previous state

        // Step 4: Update Previous Input State
        prev_in <= in;           // Update prev_in with the current input state for next cycle comparison
    end

    // Step 5: Assign Output - Implicitly done by assigning to anyedge in always block
endmodule