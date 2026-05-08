module TopModule (
    input clk,
    input [7:0] in,
    output reg [7:0] anyedge
);

    // Step 2: Declare the Previous State Register
    reg [7:0] prev_in;

    // Step 3: Edge Detection Logic
    always @(posedge clk) begin
        // Compare each bit of 'in' with 'prev_in' to detect edges
        anyedge <= in ^ prev_in; // XOR operation detects changes (edges)
        
        // Step 4: Update the Previous State Register
        prev_in <= in; // Store current 'in' state for the next cycle comparison
    end

endmodule