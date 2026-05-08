module TopModule (
    input clk,            // Step 1a: Declare input for clock
    input reset,          // Step 1a: Declare input for reset
    input [7:0] d,        // Step 1a: Declare 8-bit input for data
    output [7:0] q        // Step 1a: Declare 8-bit output for result
);

reg [7:0] q_reg;          // Step 2a: Declare internal register to hold D flip-flop state

// Step 3a: Always block triggered on the negative edge of clk
always @(negedge clk) begin
    // Step 3b: Check for reset condition
    if (reset) begin
        q_reg <= 8'h34;   // Step 3b: Set q_reg to reset value 0x34 when reset is high
    end else begin
        q_reg <= d;       // Step 3b: Assign input data d to q_reg when not resetting
    end
end

assign q = q_reg;         // Step 4a: Continuously assign q_reg to output q

endmodule