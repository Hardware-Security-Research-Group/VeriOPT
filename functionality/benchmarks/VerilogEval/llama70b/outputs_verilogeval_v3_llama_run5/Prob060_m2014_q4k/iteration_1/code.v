// Step 1: Declare the module
module TopModule(
    input  clk, 
    input  resetn, 
    input  in, 
    output out
);

// Step 2: Define the internal registers
// Fix: Use four separate DFFs instead of a single register
reg dff1, dff2, dff3, dff4;

// Step 3: Implement the shift register logic
// Fix: Update each DFF with the output of the previous DFF
always @(posedge clk or negedge resetn) begin
    // Step 4: Implement the reset logic
    if (~resetn) begin
        // Reset all DFFs to 0
        dff1 <= 1'b0;
        dff2 <= 1'b0;
        dff3 <= 1'b0;
        dff4 <= 1'b0;
    end else begin
        // Shift the input to the first DFF
        dff1 <= in;
        // Shift the output of the first DFF to the second DFF
        dff2 <= dff1;
        // Shift the output of the second DFF to the third DFF
        dff3 <= dff2;
        // Shift the output of the third DFF to the fourth DFF
        dff4 <= dff3;
    end
end

// Step 5: Implement the output logic
// Fix: Assign the output of the last DFF to the output port
assign out = dff4;

endmodule