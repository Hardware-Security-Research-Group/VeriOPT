module TopModule(
    input  clk,
    input  reset,
    output reg shift_ena
);

// Step 1: Reset Logic
// Step 1.1: Check if the reset signal is high.
// Step 1.2: If reset is high, set the count register to 4.
// Step 1.3: Set the shift_ena signal to 1.
reg [1:0] count; // Declare a counter register to keep track of the number of clock cycles the shift enable signal has been asserted.
always @(posedge clk or posedge reset) begin
    if (reset) begin // Step 1.1: Check if the reset signal is high.
        count <= 4; // Step 1.2: If reset is high, set the count register to 4.
        shift_ena <= 1; // Step 1.3: Set the shift_ena signal to 1.
    end else begin
        // Step 2: Counting Logic
        // Step 2.1: Check if the count register is greater than 0.
        // Step 2.2: If count is greater than 0, decrement the count register.
        // Step 2.3: Set the shift_ena signal to 1 if count is greater than 0.
        if (count > 0) begin // Step 2.1: Check if the count register is greater than 0.
            count <= count - 1; // Step 2.2: If count is greater than 0, decrement the count register.
            shift_ena <= 1; // Step 2.3: Set the shift_ena signal to 1 if count is greater than 0.
        end else begin
            // Step 3: Normal Operation
            // Step 3.1: Check if the count register is 0.
            // Step 3.2: If count is 0, set the shift_ena signal to 0.
            shift_ena <= 0; // Step 3.2: If count is 0, set the shift_ena signal to 0.
        end
    end
end

endmodule