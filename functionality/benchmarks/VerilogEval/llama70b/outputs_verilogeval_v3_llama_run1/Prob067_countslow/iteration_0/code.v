// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input clk, 
    input reset, 
    input slowena, 
    output [3:0] q
);

// Step 2: Define the internal signals and registers
reg [3:0] count; // 4-bit register to store the count value

// Step 3: Implement the reset logic
// On the positive edge of the clock, check if the reset input is high
always @(posedge clk) begin
    if (reset) begin // If the reset input is high, reset the count value to 0
        // Step 3: Reset the count value to 0
        count <= 4'd0;
    end else if (slowena) begin // Step 4: Implement the increment logic
        // If the slowena input is high, increment the count value by 1
        if (count == 4'd9) begin // Step 5: Implement the counting logic
            // If the count value is 9, reset it to 0 on the next clock cycle
            count <= 4'd0;
        end else begin
            // Otherwise, increment the count value by 1 on the next clock cycle
            count <= count + 1;
        end
    end
end

// Step 6: Assign the output signal q
// Assign the count value to the output signal q
assign q = count;

endmodule