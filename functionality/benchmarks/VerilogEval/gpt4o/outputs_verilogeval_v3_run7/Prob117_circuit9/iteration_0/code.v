module TopModule (
    input wire clk,
    input wire a,
    output reg [2:0] q
);

// Step 2: Register Declaration
reg [2:0] q_next;

// Step 3: Sequential Logic with Positive Edge Trigger
always @(posedge clk) begin
    // Step 4: Conditional Logic
    if (a == 1'b1) begin
        // Step 4a: If 'a' is 1, set 'q' to 4
        q <= 3'b100;
    end else begin
        // Step 4b: If 'a' is 0, increment 'q'
        q <= q + 1'b1;
    end
end

// Step 5: Since there's no reset logic specified, it is assumed starting logic is handled

// Step 6: Output Logic
// The register 'q' itself is the output, so it is directly assigned

endmodule