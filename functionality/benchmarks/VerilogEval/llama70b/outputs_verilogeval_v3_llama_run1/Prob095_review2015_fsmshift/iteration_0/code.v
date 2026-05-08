module TopModule(
    input  clk,
    input  reset,
    output reg shift_ena
);

// Step 1: Define the Module Interface
// Module name is TopModule with input ports clk, reset, and output port shift_ena

// Step 2: Determine the Reset Behavior
// When reset is asserted, assert shift_ena for exactly 4 clock cycles

// Step 3: Implement the Reset Logic
reg [1:0] reset_counter; // Counter to count the number of clock cycles after reset is asserted
reg reset_flag; // Flag to track whether the module is in the reset state or not

always @(posedge clk) begin
    // Step 4: Implement the Shift Enable Logic
    // When the module is not in the reset state, shift_ena should be low (0)
    // When the module is in the reset state, shift_ena should be high (1) for exactly 4 clock cycles
    if (reset) begin
        // Step 5: Implement the Counter and Flag Logic
        // When reset is asserted, set the flag to 1 and reset the counter to 0
        reset_flag <= 1'b1;
        reset_counter <= 2'd0;
        shift_ena <= 1'b1;
    end else if (reset_flag) begin
        // Step 5: Implement the Counter and Flag Logic
        // When the counter reaches 4, set the flag to 0 and deassert shift_ena
        if (reset_counter == 2'd3) begin
            reset_flag <= 1'b0;
            shift_ena <= 1'b0;
        end else begin
            reset_counter <= reset_counter + 1'b1;
        end
    end else begin
        // Step 4: Implement the Shift Enable Logic
        // When the module is not in the reset state, shift_ena should be low (0)
        shift_ena <= 1'b0;
    end
end

// Step 6: Combine the Logic
// Combine the reset logic, counter logic, and flag logic to generate the shift_ena output signal

endmodule