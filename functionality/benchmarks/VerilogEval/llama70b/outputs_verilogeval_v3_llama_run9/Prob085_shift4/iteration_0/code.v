module TopModule (
    input  clk,
    input  areset,
    input  load,
    input  ena,
    input  [3:0] data,
    output [3:0] q
);

// Step 1: Declare the module TopModule with the given interface
// (already done in the module declaration)

// Step 2: Define the internal registers and signals
reg [3:0] q_reg; // 4-bit register to store the shift register contents

// Step 3: Implement the asynchronous reset logic
always @(posedge clk or posedge areset) begin
    // Step 3: Reset the shift register to zero when areset is asserted
    if (areset) begin
        q_reg <= 4'd0;
    end else begin
        // Step 4: Implement the load logic
        if (load) begin
            // Load the shift register with data[3:0] when load is asserted
            q_reg <= data;
        end else if (ena) begin
            // Step 5: Implement the enable logic
            // Shift the shift register right when ena is asserted
            q_reg <= {1'b0, q_reg[3:1]};
        end
    end
end

// Step 6: Assign the output port q
assign q = q_reg;

endmodule