module TopModule(
    input clk, 
    input ar, 
    input d, 
    output reg q
);

// Step 1: Define the Module Interface
// The module TopModule has been defined with the specified interface:
// - input clk: clock signal
// - input ar: asynchronous reset signal
// - input d: data input
// - output q: data output

// Step 2: Determine the Flip-Flop Type
// The module should implement a D flip-flop, which is a type of sequential logic circuit that stores a single bit of data.
// The D flip-flop has a positive edge-triggered clock input, which means that the data is stored on the rising edge of the clock signal.

// Step 3: Implement the Asynchronous Reset
// The module has an asynchronous reset input (ar), which means that the reset signal can be applied at any time, regardless of the clock signal.
// The reset signal should reset the output q to 0.

// Step 4: Write the Verilog Code for the D Flip-Flop
// Use the following Verilog code template to implement the D flip-flop:
always @(posedge clk or negedge ar) begin
    // Step 4a: Check for asynchronous reset
    if (!ar) begin
        // asynchronous reset: reset the output q to 0
        q <= 1'b0;
    end else if (posedge clk) begin
        // positive edge-triggered clock: store the data on the rising edge of the clock signal
        q <= d;
    end
end

// Step 5: Assign the Output Signal
// The output signal q has already been assigned to the output port q in the module definition.

endmodule