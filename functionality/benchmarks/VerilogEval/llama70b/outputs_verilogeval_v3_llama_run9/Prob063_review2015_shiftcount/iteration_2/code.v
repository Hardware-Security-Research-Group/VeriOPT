module TopModule(
    input  clk,
    input  shift_ena,
    input  count_ena,
    input  data,
    output [3:0] q
);

// Step 2: Define the internal registers and wires
reg [3:0] shift_reg; // 4-bit register to store the current value of the shift register/counter

// Step 1: Declare the module and its ports (already done above)

// Step 3: Implement the shift register logic
// Step 4: Implement the down counter logic
// Step 5: Combine the shift register and down counter logic
// Fix: Add reset condition to initialize shift register
always @(posedge clk) begin
    // Step 7: Add clock edge detection
    if (count_ena) begin
        // Decrement the value in the shift register
        if (shift_reg == 4'd0) begin
            shift_reg <= 4'd0; // Handle underflow
        end else begin
            shift_reg <= shift_reg - 1;
        end
    end else if (shift_ena) begin
        // Shift the data into the shift register from most-significant-bit to least-significant-bit
        shift_reg <= {data, shift_reg[3:1]};
    end
    // Fix: Add initialization of shift register to 0 at the beginning of the simulation
    // Since there is no explicit reset signal, we initialize the shift register to 0 at the beginning
    if ($time == 0) begin
        shift_reg <= 4'd0;
    end
end

// Step 6: Assign the output
assign q = shift_reg;

endmodule