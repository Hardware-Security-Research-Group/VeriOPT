// Step 1: Declare the module TopModule with the given interface
module TopModule(
    input clk, 
    input [7:0] in, 
    output [7:0] pedge
);

// Step 2: Define the internal signals and registers
reg [7:0] prev_in; // Register to store the previous value of the input signal in
reg [7:0] pedge_reg; // Register to store the output signal pedge

// Step 3: Implement the positive edge detection logic
always @(posedge clk) begin
    // Step 3a: Update the previous value of the input signal in
    prev_in <= in;
    
    // Step 3b: Iterate over each bit of the input signal in and detect positive edges
    for (int i = 0; i < 8; i++) begin
        // Step 3c: Check if the current value is 1 and the previous value is 0
        if (in[i] == 1 && prev_in[i] == 0) begin
            // Step 3d: Set the corresponding output bit in pedge to 1
            pedge_reg[i] <= 1;
        end else begin
            // Step 3e: Otherwise, set the corresponding output bit in pedge to 0
            pedge_reg[i] <= 0;
        end
    end
end

// Step 4: Assign the output signal pedge
assign pedge = pedge_reg;

endmodule