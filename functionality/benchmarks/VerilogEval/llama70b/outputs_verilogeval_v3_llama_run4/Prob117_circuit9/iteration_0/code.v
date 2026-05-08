// Step 1: Analyze the simulation waveforms and determine the state machine
// The module implements a simple state machine with a 3-bit output q

module TopModule(
    input  clk,
    input  a,
    output [2:0] q
);

// Step 3: Define the registers and wires
reg [2:0] q_reg; // 3-bit register to store the output q

// Step 4: Implement the state machine logic
always @(posedge clk) begin
    // Step 4: Implement the state machine logic
    // If a is high, keep q constant at 4
    if (a) begin
        q_reg <= 4;
    end
    // If a is low, increment q by 1, wrapping around to 0 after reaching 7
    else if (q_reg == 7) begin
        q_reg <= 0;
    end
    else begin
        q_reg <= q_reg + 1;
    end
end

// Step 6: Assign the output q
assign q = q_reg;

// Initialize the output q to 4 when a is high and clk is low
initial begin
    q_reg = 4;
end

endmodule