// Step 1: Declare the module
module TopModule(
    input  clk, 
    input  resetn, 
    input  in, 
    output out
);

// Step 2: Define the internal registers
reg [3:0] dff_out;

// Step 3: Implement the shift register logic
// Step 4: Implement the reset logic
always @(posedge clk or negedge resetn) begin
    // Step 4: Implement the reset logic
    if (~resetn) begin
        // Reset all DFFs
        dff_out <= 4'b0000;
    end else begin
        // Step 3: Implement the shift register logic
        dff_out <= {dff_out[2:0], in};
    end
end

// Step 5: Implement the output logic
assign out = dff_out[3];

endmodule