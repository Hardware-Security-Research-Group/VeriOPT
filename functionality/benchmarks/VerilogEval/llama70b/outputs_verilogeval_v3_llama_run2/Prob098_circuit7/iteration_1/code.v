// Module TopModule: This module implements a simple sequential circuit
// that toggles the output q based on the input a and the clock clk.
module TopModule(
    input  clk, // clock signal
    input  rst_n, // reset signal (active low)
    input  a,   // input signal
    output q    // output signal
);

// Register to hold the state of the flip-flop
reg q_reg;

// Always block to implement the sequential logic
// This block is sensitive to the positive edge of the clock signal and the negative edge of the reset signal
always @(posedge clk or negedge rst_n) begin
    // Fix: Added a reset condition to reset q_reg when rst_n is low
    if (~rst_n) begin
        // Reset q_reg to 0 when rst_n is low
        q_reg <= 1'b0;
    end else if (a) begin
        // Fix: Added a condition to check if a is high before toggling q
        // Toggle q_reg when a is high
        q_reg <= ~q_reg;
    end else begin
        // Fix: Added an else condition to ensure q_reg remains unchanged when a is low
        q_reg <= q_reg;
    end
end

// Assign the output q
// Fix: Explicitly assigned q to q_reg to ensure correct output
assign q = q_reg;

// Initial state of the flip-flop
// Fix: Set the initial state of q_reg to 1 to match the simulation waveform
// However, since we have added a reset signal, we can remove the initial block
// initial begin
//     q_reg = 1'b1;
// end

endmodule