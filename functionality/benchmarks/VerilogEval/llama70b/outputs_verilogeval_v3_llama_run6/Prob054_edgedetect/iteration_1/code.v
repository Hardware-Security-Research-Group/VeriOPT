module TopModule(
    input clk,
    input [7:0] in,
    output reg [7:0] pedge // Fix 1: Declare pedge as reg instead of wire
);

reg [7:0] prev_in; // declare an 8-bit register to store the previous values of in

// Use a single always block to update prev_in and pedge
always @(posedge clk) begin
    // update the values stored in prev_in on the positive edge of the clock signal clk
    prev_in <= in; // assign the current value of in to prev_in
    
    // Fix 2: Assign values to pedge directly inside the always block
    for (int i = 0; i < 8; i++) begin
        if (in[i] == 1 && prev_in[i] == 0) begin
            // If the condition is true, set the corresponding output bit in pedge to 1
            pedge[i] = 1; // Fix 3: Assign 1 to pedge[i] when the condition is true
        end else begin
            // If the condition is false, set the corresponding output bit in pedge to 0
            pedge[i] = 0; // Fix 4: Assign 0 to pedge[i] when the condition is false
        end
    end
end

// Initialize prev_in and pedge to 0
initial begin
    prev_in = 8'b0; // initialize prev_in to 8'b0
    pedge = 8'b0; // initialize pedge to 8'b0
end

endmodule