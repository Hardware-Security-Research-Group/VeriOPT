// Step 1: Define the module interface
module TopModule(
    input  clk, // Input clock signal
    input  reset, // Input reset signal
    input  [7:0] d, // 8-bit input data
    output [7:0] q // 8-bit output data
);

// Step 2: Define the internal signals
// Define 8 internal signals (each 1 bit) to represent the output of each D flip-flop
reg [7:0] q_reg; // Register to hold the output of each D flip-flop

// Step 3: Implement the D flip-flops
// Implement the D flip-flops with active high synchronous reset
// Step 3.1: Always block to handle the reset and clock edge
// FIX: Changed the sensitivity list to only include posedge clk
//      to ensure that the reset signal is applied on the positive edge of the clock signal
always @(posedge clk) begin
    // Step 3.2: If reset is high, reset all flip-flops to zero
    // FIX: Moved the reset check inside the always block to ensure that it is applied on the positive edge of the clock signal
    if (reset) begin
        q_reg <= 8'd0; // Reset all flip-flops to zero
    end else begin
        // Step 3.3: Update the output of each flip-flop on the positive edge of clk
        q_reg <= d; // Update the output of each flip-flop
    end
end

// Step 4: Connect the inputs and outputs
// Assign the output of each flip-flop to the corresponding bit of q
assign q = q_reg; // Assign the output of each flip-flop to q

endmodule