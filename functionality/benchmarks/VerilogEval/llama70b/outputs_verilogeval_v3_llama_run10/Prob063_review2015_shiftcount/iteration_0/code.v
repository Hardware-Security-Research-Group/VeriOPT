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
    // Step 2: Implement the logic for shifting in data from the data input port when shift_ena is 1
    if (shift_ena) begin
        // Shift the data in most-significant-bit first
        shift_register <= {data, shift_register[3:1]};
    end
    // Step 3: Implement the down counter logic
    else if (count_ena) begin
        // Decrement the value by 1 when count_ena is 1
        shift_register <= shift_register - 1'b1;
    end
end

// Step 5: Assign output
assign q = shift_register;

// No reset or initial conditions needed for this problem

endmodule