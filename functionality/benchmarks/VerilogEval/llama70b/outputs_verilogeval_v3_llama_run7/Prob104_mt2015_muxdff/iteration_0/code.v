// Step 1: Define the Module Interface
module TopModule (
    input clk,  // clock signal
    input L,    // load signal
    input q_in, // input signal for the flip-flop
    input r_in, // input signal for the multiplexer
    output reg Q // output signal of the flip-flop
);

// Step 2: Design the Flip-Flop
// Create a flip-flop that can store a single bit of data
reg q; // internal flip-flop
// Implement the flip-flop logic
always @(posedge clk) begin
    // Step 2: Design the Flip-Flop
    // load the flip-flop with the input signal "q_in" when L is asserted
    if (L) begin
        q <= q_in; // load the flip-flop with q_in
    end else begin
        // otherwise, do not change the flip-flop value
        q <= q; // hold the flip-flop value
    end
end

// Step 3: Design the 2:1 Multiplexer
// Create a 2:1 multiplexer that selects between the input signal "r_in" and the output of the flip-flop
wire mux_out; // output of the multiplexer
// Implement the multiplexer logic
// Step 3: Design the 2:1 Multiplexer
assign mux_out = (L) ? r_in : q; // select between r_in and q based on L

// Step 4: Combine the Flip-Flop and Multiplexer
// Combine the flip-flop and multiplexer into a single module "TopModule"
// Implement the output logic
// Step 4: Combine the Flip-Flop and Multiplexer
always @(posedge clk) begin
    // output the multiplexer output
    Q <= mux_out;
end

// Step 5: Implement the Logic
// Implement the logic for the flip-flop and multiplexer using Verilog code
// The logic is already implemented in the above steps
// Step 5: Implement the Logic
// No additional logic is required

endmodule