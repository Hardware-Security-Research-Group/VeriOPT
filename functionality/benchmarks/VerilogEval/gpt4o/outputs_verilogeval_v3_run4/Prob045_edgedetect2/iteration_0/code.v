module TopModule (
    input clk,               // Clock input
    input [7:0] in,          // 8-bit input vector
    output reg [7:0] anyedge // 8-bit output vector for edge detection
);

    // Step 2: Register Declaration
    reg [7:0] prev_in; // Register to hold the previous state of input 'in'

    // Step 3: Detecting Changes
    always @(posedge clk) begin
        // a. Store the Previous State
        prev_in <= in; // Store current input state into prev_in

        // b. Edge Detection Logic
        // Compare each bit of 'in' with 'prev_in' to detect changes
        anyedge <= prev_in ^ in; // XOR operation detects any bit change
    end

endmodule