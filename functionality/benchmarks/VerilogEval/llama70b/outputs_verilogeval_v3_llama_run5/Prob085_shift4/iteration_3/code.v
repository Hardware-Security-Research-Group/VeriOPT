module TopModule(
    input clk,
    input areset,
    input load,
    input ena,
    input [3:0] data,
    output [3:0] q
);

// Step 2: Define the internal signals and registers
reg [3:0] q_reg; // 4-bit register to store the contents of the shift register

// Step 3: Implement the asynchronous reset logic
// Fix: Add a separate always block to handle the asynchronous reset
always @(negedge areset) begin
    // Reset q_reg to zero when areset is low
    q_reg <= 4'd0;
end

// Step 4: Implement the load and enable logic
// Fix: Use a separate always block to handle the load and enable logic
always @(posedge clk) begin
    // If load is asserted, load q_reg with data
    if (load) begin
        q_reg <= data; // Load q_reg with data
    end else if (ena) begin
        // Shift q_reg right by one bit
        q_reg <= {1'b0, q_reg[3:1]};
    end else begin
        // Do nothing if neither load nor ena is asserted
        q_reg <= q_reg;
    end
end

// Step 7: Assign the output
assign q = q_reg;

endmodule