module TopModule(
    input clk,
    input shift_ena,
    input count_ena,
    input data,
    output [3:0] q
);

// Step 1: Determine the internal signals and registers
reg [3:0] shift_register; // 4-bit register for the shift register

// Step 2: Implement the shift register logic
always @(posedge clk) begin
    // Check if shift_ena is 1
    if (shift_ena) begin
        // Shift the data in most-significant-bit first
        // Fix: Ensure that the shift_register does not overflow
        shift_register <= {data, shift_register[3:1]};
    end
    // Check if count_ena is 1
    else if (count_ena) begin
        // Check for underflow before decrementing
        // Fix: Ensure that the shift_register does not underflow
        if (shift_register != 0) begin
            shift_register <= shift_register - 1'b1;
        end
        // Fix: If shift_register is 0, do not change its value
        else begin
            shift_register <= shift_register;
        end
    end
    // Fix: If neither shift_ena nor count_ena is 1, do not change the shift_register
    else begin
        shift_register <= shift_register;
    end
end

// Step 5: Assign output
assign q = shift_register;

// No reset or initial conditions needed for this problem

endmodule