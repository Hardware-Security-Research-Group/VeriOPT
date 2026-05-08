module TopModule (
    input wire clk,
    input wire [7:0] in,
    output reg [7:0] anyedge
);

// Step 2: Register Declaration
reg [7:0] prev_in; // Register to hold the previous state of 'in'

// Step 3: Sequential Logic for Edge Detection
always @(posedge clk) begin
    // Sub-step 3a: Compare current 'in' with 'prev_in'
    // Sub-step 3b: Detect any edge and set 'edge_detected' accordingly
    anyedge <= (in ^ prev_in); // XOR operation to detect changes

    // Step 4: Update Previous State
    prev_in <= in; // Update 'prev_in' with current 'in' for next cycle
end

endmodule