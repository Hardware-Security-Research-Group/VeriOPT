// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input clk, // input clock signal
    input [7:0] in, // 8-bit input signal
    output [7:0] pedge // 8-bit output signal
);

// Step 2: Define the internal signals and registers
reg [7:0] prev_in; // 8-bit register to store the previous value of the input signal in
reg [7:0] pedge_reg; // 8-bit register to store the output signal pedge

// Step 3: Implement the positive edge detection logic
always @(posedge clk) begin
    // Step 3a: Store the current value of the input signal in the previous value register
    prev_in <= in;
    
    // Step 3b: Iterate over each bit in the input signal in
    for (int i = 0; i < 8; i++) begin
        // Step 3c: Check if the current value is 1 and the previous value is 0
        if (in[i] == 1'b1 && prev_in[i] == 1'b0) begin
            // Step 3d: Set the corresponding output bit in pedge to 1
            pedge_reg[i] <= 1'b1;
        end else begin
            // Step 3e: Set the corresponding output bit in pedge to 0
            pedge_reg[i] <= 1'b0;
        end
    end
end

// Step 4: Assign the output signal pedge to the output port
assign pedge = pedge_reg;

endmodule