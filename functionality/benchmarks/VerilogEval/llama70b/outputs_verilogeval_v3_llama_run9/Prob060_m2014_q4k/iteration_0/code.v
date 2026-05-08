module TopModule(
    input  clk,
    input  resetn,
    input  in,
    output out
);

// Step 1a: Define the input ports
// Step 1b: Define the output port (already defined in the module declaration)

// Step 2a: Define the DFFs as reg type variables
reg dff1, dff2, dff3, dff4;

// Step 3a: On the positive edge of the clock, update the value of each DFF
// Step 3b: Implement the synchronous reset logic
always @(posedge clk or negedge resetn) begin
    // Step 3b: Synchronous reset logic
    if (~resetn) begin
        dff1 <= 1'b0;
        dff2 <= 1'b0;
        dff3 <= 1'b0;
        dff4 <= 1'b0;
    end else begin
        // Step 3a: Update the value of each DFF
        dff1 <= in;
        dff2 <= dff1;
        dff3 <= dff2;
        dff4 <= dff3;
    end
end

// Step 4a: Assign the value of dff4 to out
// Step 5a: This is a continuous assignment, no need for an always block
assign out = dff4;

endmodule