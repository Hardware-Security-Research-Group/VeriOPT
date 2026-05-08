module TopModule(
    input clk,
    input reset,
    output [3:0] q
);

// Step 2: Declare the internal signals and registers
reg [3:0] count; // 4-bit register to store the current count value

// Step 3: Implement the reset logic
always @(posedge clk) begin
    // Step 6: Specify the clock edge and reset condition
    if (reset) begin // reset input is active high synchronous
        // Step 3: Reset the count register to 0 when the reset input is high
        count <= 4'd0;
    end else begin
        // Step 4: Implement the counting logic
        if (count == 4'd15) begin // check if the count register has reached its maximum value
            count <= 4'd0; // reset the count register to 0
        end else begin
            count <= count + 1; // increment the count register by 1
        end
    end
end

// Step 5: Assign the output signal
assign q = count; // assign the value of the count register to the q output port

// Step 1: Define the module and its ports (already done in the module declaration)

endmodule