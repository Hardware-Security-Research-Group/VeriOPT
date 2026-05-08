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

// Step 3: Implement the asynchronous reset logic and synchronous load and enable logic
// Fix: Combine the asynchronous reset with the synchronous logic
always @(posedge clk or negedge areset) begin
    // Fix: Check for areset first, and reset the shift register to zero if it's low
    if (!areset) begin
        // Reset the shift register to zero when areset goes low
        shift_reg <= 4'd0;
    end else if (load) begin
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

// Step 5: Assign the output q
// Assign the output q to the current state of the shift register
assign q = shift_reg;

endmodule