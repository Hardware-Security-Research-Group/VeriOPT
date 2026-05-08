module TopModule(
    input  clk,
    input  [7:0] in,
    output [7:0] pedge
);

// Step 2: Initialize Registers
reg [7:0] prev_in; // Register to store previous input vector values

// Step 3: Detect Edges and assign output
always @(posedge clk) begin
    // Compare each bit of the current input vector with the corresponding bit of the previous input vector
    for (int i = 0; i < 8; i++) begin
        // If a bit has changed from 0 to 1, set the corresponding output bit in pedge
        if (~prev_in[i] && in[i]) begin
            pedge[i] <= 1'b1;
        end else begin
            pedge[i] <= 1'b0;
        end
    end
    
    // Step 4: Update Previous Values
    prev_in <= in; // Update the previous input vector registers with the current input vector values
end

endmodule