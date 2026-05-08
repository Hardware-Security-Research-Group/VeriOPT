module TopModule(
    input  clk,
    input  areset,
    input  load,
    input  ena,
    input  [3:0] data,
    output [3:0] q
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration)

// Step 2: Define the internal registers and wires
reg [3:0] q_reg; // Internal register to hold the state of the shift register

// Step 3: Implement the asynchronous reset logic
always @(posedge areset or posedge clk) begin
    // Step 3: Reset the shift register to zero when areset is asserted
    if (!areset) begin
        q_reg <= 4'd0;
    end else begin
        // Step 4: Implement the load logic
        // Step 5: Implement the shift logic
        if (load) begin
            // Load the shift register with the input data
            q_reg <= data;
        end else if (ena) begin
            // Shift the contents of the shift register to the right
            q_reg <= {1'b0, q_reg[3:1]};
        end
    end
end

// Step 6: Assign the output
assign q = q_reg;

endmodule