// Step 1: Declare the module
module TopModule(
    input clk, 
    input [7:0] in, 
    output [7:0] pedge
);

// Step 2: Define internal signals
reg [7:0] prev_in; // internal signal to store the previous value of in

// Step 3: Detect edge transitions
always @(*) begin
    // Step 4: Generate output signals
    for (int i = 0; i < 8; i++) begin
        // Check if the current bit is 1 and the previous bit is 0
        if (in[i] == 1 && prev_in[i] == 0) begin
            pedge[i] = 1; // Set the corresponding bit in pedge to 1
        end else begin
            pedge[i] = 0; // Otherwise, set it to 0
        end
    end
end

// Step 5: Update previous values
always @(posedge clk) begin
    // Update the previous values with the current values of in
    prev_in <= in;
end

endmodule