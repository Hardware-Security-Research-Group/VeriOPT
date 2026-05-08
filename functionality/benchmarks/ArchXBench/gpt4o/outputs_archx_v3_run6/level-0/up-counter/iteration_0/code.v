module up_counter8(
    input clk,      // Clock signal
    input rst,      // Synchronous active-high reset
    output [7:0] count // 8-bit output: incremented value every clock cycle
);

// Step 2: Define Internal Registers
reg [7:0] count_reg; // Register to hold the current count value

// Step 3: Implement Synchronous Logic
always @(posedge clk) begin
    // Step 4: Implement Synchronous Reset
    if (rst) begin
        // Substep 4a: If reset is high, set the count register to 0
        count_reg <= 8'b00000000;
    end else begin
        // Substep 4b: If reset is low, increment the count register
        count_reg <= count_reg + 1;
    end
end

// Step 5: Assign Output
assign count = count_reg; // Assign the value of count_reg to the output port count

endmodule