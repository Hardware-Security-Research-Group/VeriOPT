module TopModule (
    input clk,           // Step 1a: Declare input port for clock signal
    input reset,         // Step 1a: Declare input port for reset signal
    input [7:0] d,       // Step 1a: Declare 8-bit input port for data
    output [7:0] q       // Step 1a: Declare 8-bit output port for the output of D flip-flops
);

    reg [7:0] q_reg;     // Step 2a: Declare an internal 8-bit register to hold the state of D flip-flops

    // Step 3a: Always block triggered on the negative edge of clk
    always @(negedge clk) begin
        // Step 3b: Check if reset is active
        if (reset) begin
            q_reg <= 8'b00110100;  // Reset to 0x34 (Step 3b: Set q_reg to 0x34 if reset is active)
        end else begin
            q_reg <= d;            // Otherwise, update q_reg with the value of d
        end
    end

    // Step 4a: Assign the value of q_reg to the output q
    assign q = q_reg;

endmodule