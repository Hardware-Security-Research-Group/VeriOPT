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
always @(posedge clk) begin
    // Step 7: Add clock edge detection
    if (shift_ena) begin
        // Shift the data into the shift register from most-significant-bit to least-significant-bit
        shift_reg <= {data, shift_reg[3:1]};
    end
    // Step 4: Implement the down counter logic
    else if (count_ena) begin
        // Decrement the value in the shift register
        if (shift_reg == 4'd0) begin
            shift_reg <= 4'd0; // Handle underflow
        end else begin
            shift_reg <= shift_reg - 1;
        end
    end
end

// Step 6: Assign the output
assign q = shift_reg;

// Step 5: Combine the shift register and down counter logic
// Since the full system doesn't ever use shift_ena and count_ena together, 
// it does not matter what the circuit does if both control inputs are 1.
// In this implementation, shift_ena has higher priority than count_ena.

endmodule