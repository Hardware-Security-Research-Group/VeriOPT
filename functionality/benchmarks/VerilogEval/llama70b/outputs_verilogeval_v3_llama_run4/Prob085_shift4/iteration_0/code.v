module TopModule(
    input  clk,
    input  areset,
    input  load,
    input  ena,
    input  [3:0] data,
    output reg [3:0] q
);

// Step 2: Define the internal registers and variables
reg [3:0] shift_reg;

// Step 3: Implement the asynchronous reset logic
// Step 4: Implement the synchronous load and enable logic
always @(posedge clk or negedge areset) begin
    // Step 3: Implement the asynchronous reset logic
    if (!areset) begin
        // Reset the shift register to zero
        shift_reg <= 4'd0;
    end else begin
        // Step 4: Implement the synchronous load and enable logic
        if (load) begin
            // Load the shift register with the data input
            shift_reg <= data;
        end else if (ena) begin
            // Shift the shift register to the right
            shift_reg <= {1'b0, shift_reg[3:1]};
        end else begin
            // Do nothing if neither load nor ena is asserted
            shift_reg <= shift_reg;
        end
    end
end

// Step 5: Assign the output q
// Step 6: Prioritize the load input over the enable input
// The output q is assigned directly to the shift register, so no additional logic is needed
// to prioritize load over ena, as this is handled in the always block above
assign q = shift_reg;

endmodule