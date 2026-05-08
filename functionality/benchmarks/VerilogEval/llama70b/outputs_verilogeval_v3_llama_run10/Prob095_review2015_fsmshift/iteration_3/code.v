module TopModule(
    input  clk,
    input  reset,
    output reg shift_ena
);

reg [2:0] count; // Declare a counter register to keep track of the number of clock cycles the shift enable signal has been asserted.
reg reset_prev = 0; // Declare a register to store the previous value of the reset signal and initialize it to 0.

always @(posedge clk) begin
    // Step 1: Store the previous value of the reset signal.
    reset_prev <= reset;
    
    // Step 2: Check if the reset signal is high.
    if (reset) begin
        // Step 2.1: Reset the count register to 4 when the reset signal is asserted.
        // Fix: Reset the count register to 4 when the reset signal is asserted.
        count <= 4;
        
        // Step 2.2: Set the shift enable signal to 1 when the reset signal is asserted.
        // Fix: Set the shift enable signal to 1 when the reset signal is asserted.
        shift_ena <= 1;
    end else if (reset_prev && !reset) begin
        // Step 3: Check if the reset signal is deasserted after being asserted.
        // Fix: Set the count register to 4 when the reset signal is deasserted.
        count <= 4;
        
        // Fix: Set the shift enable signal to 1 when the reset signal is deasserted.
        shift_ena <= 1;
    end else if (count > 0) begin
        // Step 4: Decrement the count register.
        // Fix: Decrement the count register only when the reset signal is not being deasserted.
        if (reset_prev && !reset) begin
            // Fix: Do not decrement the count register when the reset signal is being deasserted.
            count <= count;
        end else begin
            // Fix: Decrement the count register when the reset signal is not being deasserted.
            count <= count - 1;
        end
        
        // Step 4.1: Set the shift enable signal to 1.
        shift_ena <= 1;
    end else begin
        // Step 5: Set the shift enable signal to 0 when the count register is 0.
        shift_ena <= 0;
    end
end

endmodule