module TopModule(
    input clk, 
    input ar, 
    input d, 
    output reg q
);

// The module TopModule has been defined with the specified interface
// - input clk: clock signal
// - input ar: asynchronous reset signal
// - input d: data input
// - output q: data output

// The module should implement a D flip-flop, which is a type of sequential logic circuit that stores a single bit of data.
// The D flip-flop has a positive edge-triggered clock input, which means that the data is stored on the rising edge of the clock signal.

// The module has an asynchronous reset input (ar), which means that the reset signal can be applied at any time, regardless of the clock signal.
// The reset signal should reset the output q to 0.

reg q;
reg prev_clk; // declare a register to store the previous value of the clock signal

// Use a single always block with a sensitivity list that includes both the clock edge and the reset edge
always @(posedge clk or negedge ar) begin
    // Check for asynchronous reset
    if (!ar) begin
        // reset the output q to 0
        q <= 1'b0;
        // reset the previous clock value to 0
        prev_clk <= 1'b0;
    end else begin
        // check if the clock signal has risen
        if (clk && !prev_clk) begin
            // store the data on the rising edge of the clock signal
            q <= d;
        end
        // update the previous clock value
        prev_clk <= clk;
    end
end

endmodule