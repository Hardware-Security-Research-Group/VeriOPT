module TopModule(
    input clk,
    input reset,
    output reg shift_ena
);

// Step 1: Define the module and its interface
// The module is defined as TopModule with input ports clk and reset, and output port shift_ena

reg [1:0] reset_counter; // Counter to count the number of clock cycles since reset

// Step 2: Determine the reset behavior
// We will use a counter to count the number of clock cycles since reset was asserted
always @(posedge clk) begin
    // Step 3: Implement the counter for reset
    if (reset) begin
        // Reset the shift_ena signal and the reset_counter
        // Fix: Assert shift_ena and reset reset_counter when reset is asserted
        shift_ena <= 1'b1;
        reset_counter <= 1'b1;
    end else if (reset_counter != 0) begin
        // Step 4: Keep the shift_ena signal asserted for 4 clock cycles
        // Fix: Keep shift_ena asserted and increment reset_counter until it reaches 4
        if (reset_counter < 4) begin
            shift_ena <= 1'b1;
            reset_counter <= reset_counter + 1'b1;
        end else begin
            // Step 5: Deassert the shift_ena signal after 4 clock cycles
            // Fix: Deassert shift_ena and reset reset_counter when it reaches 4
            shift_ena <= 1'b0;
            reset_counter <= 0;
        end
    end else begin
        // Step 6: Keep the shift_ena signal deasserted
        // Fix: Keep shift_ena deasserted when reset_counter is 0
        shift_ena <= 1'b0;
    end
end

endmodule