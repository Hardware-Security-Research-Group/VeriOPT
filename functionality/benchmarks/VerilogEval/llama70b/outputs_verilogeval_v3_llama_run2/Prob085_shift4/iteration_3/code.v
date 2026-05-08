module TopModule(
    input  clk,
    input  areset,
    input  load,
    input  ena,
    input  [3:0] data,
    output [3:0] q
);

// Step 1: Declare the module and its ports (already done)

// Step 2: Define the internal signals and registers
reg [3:0] q_reg; // register to store the contents of the shift register

// Step 3: Implement the asynchronous reset logic
// Fix 1: Implement the asynchronous reset logic correctly
always @(negedge areset) begin
    // Asynchronous reset: reset q_reg to zero when areset is asserted
    q_reg <= 4'b0;
end

// Step 4: Implement the load and shift logic
// Fix 2: Implement the load and shift logic correctly
always @(posedge clk) begin
    if (load) begin
        // If load is asserted, assign the data input to q_reg
        // This will have priority over the shift operation
        q_reg <= data;
    end else if (ena && !load) begin
        // If ena is asserted and load is not asserted, shift the contents of q_reg one bit to the right
        q_reg <= {1'b0, q_reg[3:1]};
    end
end

// Step 5: Assign the q output
assign q = q_reg;

endmodule