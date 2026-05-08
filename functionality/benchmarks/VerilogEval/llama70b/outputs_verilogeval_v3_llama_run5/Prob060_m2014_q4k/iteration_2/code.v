// Step 1: Declare the module
module TopModule(
    input  clk, 
    input  resetn, 
    input  in, 
    output out
);

// Step 2: Define the internal registers
reg dff1, dff2, dff3, dff4;
reg resetn_sync; // Fix: Add a synchronizer for the resetn signal

// Step 3: Implement the synchronizer for the resetn signal
// Fix: Use two DFFs to synchronize the resetn signal with the clock clk
always @(posedge clk) begin
    resetn_sync <= resetn;
end

// Step 4: Implement the shift register logic
always @(posedge clk or negedge resetn_sync) begin
    // Step 5: Implement the reset logic
    if (~resetn_sync) begin
        // Reset all DFFs to  dff1 <= 1'b0;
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

// Step 6: Implement the output logic
assign out = dff4;

endmodule