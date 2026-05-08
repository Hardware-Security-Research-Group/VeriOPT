// Step 1: Module Declaration
module TopModule(
    // input ports
    input clk,
    input [7:0] in,
    // output ports
    output [7:0] anyedge
);

// Step 2: Internal Registers and Wires
reg [7:0] prev_in; // internal register to store previous state of in
reg [7:0] anyedge_reg; // internal register to store output of edge detection logic

// Step 3: Edge Detection Logic
// Using a simple XOR operation to detect edges, and storing the result in anyedge_reg
// This will set anyedge_reg to 1 for each bit in 'in' that has changed since the previous clock cycle
always @(posedge clk) begin
    // Step 4: Sequential Logic
    // Update internal register with current state of in
    prev_in <= in; 
    // Update anyedge_reg with the XOR of in and prev_in
    anyedge_reg <= (in ^ prev_in); 
end

// Step 5: Assign output of edge detection logic to anyedge
// Assign the value of anyedge_reg to the output anyedge
assign anyedge = anyedge_reg;

// Step 6: Initialization
// Initialize internal registers to default value
initial begin
    // Initialize prev_in to 0
    prev_in = 8'd0; 
    // Initialize anyedge_reg to 0
    anyedge_reg = 8'd0; 
end

endmodule