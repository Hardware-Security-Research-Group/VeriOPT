module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output reg [31:0] out
);

// Register declarations
reg [31:0] prev_in;        // Register to hold the previous state of the input
reg [31:0] capture_reg;    // Register to hold the captured states

// Wire declaration for transition detection
wire [31:0] transition;

// Fix: Review Transition Detection Logic
assign transition = prev_in & ~in; // Detects 1 to 0 transition for each bit

// Combined Sequential Logic for State Capture, Reset, and Output Assignment
always @(posedge clk) begin
    if (reset) begin
        // Fix: Ensure Correct Reset Logic
        capture_reg <= 32'b0; // Reset capture register to zero
        prev_in <= 32'b0;     // Reset previous input register to zero
        out <= 32'b0;         // Reset output to zero
    end else begin
        // Fix: Ensure Capture and Output Logic
        capture_reg <= capture_reg | transition; // Capture transitions and maintain state
        prev_in <= in;                           // Update previous input
        out <= capture_reg;                      // Sync output with capture register
    end
end

endmodule