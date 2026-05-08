// Step 1: Define the Module Interface
module TopModule(
    input  clk,         // clock signal
    input  areset,      // asynchronous reset signal
    input  [7:0] d,     // 8-bit input data
    output [7:0] q      // 8-bit output data
);

// Step 2: Declare Internal Signals
reg [7:0] q_int; // internal 8-bit signal to hold the output of DFFs

// Step 3: Implement D Flip-Flops
// 3a. Use an always block to describe the behavior of each DFF
// 3b. Specify the asynchronous reset condition for each DFF
// 3c. Specify the clock edge triggering for each DFF
always @(posedge clk or posedge areset) begin
    // Step 5: Implement Reset Logic
    // 5a. Use an always block to reset the internal signal q_int to 0 when areset is high
    // 5b. Specify the asynchronous reset condition for the internal signal q_int
    if (areset) begin
        q_int <= 8'd0; // reset output to 0
    end else begin
        q_int <= d; // assign input data to internal signal
    end
end

// Step 4: Assign Output
// 4a. Use a continuous assignment to connect the internal signal q_int to the output port q
assign q = q_int; // assign internal signal to output port

endmodule