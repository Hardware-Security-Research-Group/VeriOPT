module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);

// Step 2: Register and Wire Declarations
reg [31:0] prev_in;        // Register to hold the previous state of the input
reg [31:0] capture_reg;    // Register to hold the captured states
wire [31:0] transition;    // Wire to detect transitions from 1 to 0

// Step 3: Transition Detection Logic
assign transition = prev_in & ~in; // Detects 1 to 0 transition for each bit

// Step 4: Sequential Logic for State Capture and Reset
always @(posedge clk) begin
    if (reset) begin
        // Step 4a: Reset Logic
        capture_reg <= 32'b0; // Reset capture register to zero
        prev_in <= 32'b0;     // Reset previous input register to zero
    end else begin
        // Step 4b: Capture Transition States
        capture_reg <= capture_reg | transition; // Capture transitions
        prev_in <= in;                           // Update previous input
    end
end

// Step 5: Output Assignment
assign out = capture_reg; // Assign captured states to output

endmodule