// Step 1: Define the module interface
module TopModule(
    input  clk, // clock signal
    input  w,  // input from the previous stage of the shift register
    input  R,  // value to load
    input  E,  // enable shift signal
    input  L,  // load signal
    output reg Q  // output of the module
);

// Step 2-3: No additional code needed for these steps

// Step 4: Design the sequential logic
// The module should have a flip-flop or a latch to store the current value of Q
reg q_reg; // register to store the current value of Q
always @(posedge clk) begin // positive edge triggered
    // The module should load the value R when the load signal L is asserted
    if (L) begin // load signal is asserted
        q_reg <= R; // load the value R
    end 
    // The module should shift the value w from the previous stage when the enable shift signal E is asserted and the load signal L is not asserted
    else if (E) begin // enable shift signal is asserted and load signal is not asserted
        q_reg <= w; // shift the value w
    end 
    // If neither load nor shift is enabled, keep the current value
    else begin
        q_reg <= q_reg; // keep the current value
    end
end

// Step 5: Implement the combinational logic
// No additional combinational logic needed, as the sequential logic already implements the required functionality

// Step 6: Assign the output Q
assign Q = q_reg; // assign the output Q to the register value

endmodule