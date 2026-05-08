module TopModule (
    input clk,  // Step 1: Declare input port for clock
    input d,    // Step 1: Declare input port for data
    output reg q // Step 1: Declare output port for output Q
);

// Step 2: Declare internal register to store the state of the D flip-flop
reg internal_q;

// Step 3: Always block for sequential logic
always @(posedge clk) begin
    // On the positive edge of the clock, update the internal register with input d
    internal_q <= d;
end

// Step 4: Assign the value of the internal register to the output q
assign q = internal_q;

endmodule