module TopModule(
    input clk,
    input reset,
    output [2:0] ena,
    output [15:0] q
);

// Step 1: Define the module interface
// Module name is TopModule with input and output ports as specified
// Input ports: clk, reset
// Output ports: ena (3 bits), q (16 bits)

// Step 2: Define the internal signals and registers
// Define internal signals and registers to store the current state of the counter
reg [3:0] ones_digit; // 4-bit signal to store the ones digit of the counter
reg [3:0] tens_digit; // 4-bit signal to store the tens digit of the counter
reg [3:0] hundreds_digit; // 4-bit signal to store the hundreds digit of the counter
reg [3:0] thousands_digit; // 4-bit signal to store the thousands digit of the counter
reg [2:0] ena_reg; // 3-bit register to store the enable signals for the upper three digits

// Step 3: Implement the BCD counter logic
// Implement the logic to increment the BCD counter
// Fix: Make the reset synchronous by only triggering on the positive edge of the clock
always @(posedge clk) begin
    // Step 5: Implement the reset logic
    // Reset the counter and enable signals on the positive edge of the reset signal
    if (reset) begin
        // Reset all internal registers and signals to 0
        ones_digit <= 4'd0;
        tens_digit <= 4'd0;
        hundreds_digit <= 4'd0;
        thousands_digit <= 4'd0;
        ena_reg <= 3'd0; // Reset the enable signals
        // Fix: Ensure that the reset is synchronous by resetting all registers on the positive edge of the clock
    end else begin
        // Increment the ones digit on every clock cycle
        if (ones_digit == 4'd9) begin
            ones_digit <= 4'd0;
            // Increment the tens digit when the ones digit overflows
            if (tens_digit == 4'd9) begin
                tens_digit <= 4'd0;
                // Increment the hundreds digit when the tens digit overflows
                if (hundreds_digit == 4'd9) begin
                    hundreds_digit <= 4'd0;
                    // Increment the thousands digit when the hundreds digit overflows
                    if (thousands_digit == 4'd9) begin
                        // Handle the case where the thousands digit overflows
                        thousands_digit <= 4'd0;
                    end else begin
                        thousands_digit <= thousands_digit + 1'd1;
                    end
                end else begin
                    hundreds_digit <= hundreds_digit + 1'd1;
                end
            end else begin
                tens_digit <= tens_digit + 1'd1;
            end
        end else begin
            ones_digit <= ones_digit + 1'd1;
        end
    end
end

// Step 4: Implement the enable signal logic
// Set the enable signal for the tens digit to 1 when the ones digit is 9
// Set the enable signal for the hundreds digit to 1 when the tens digit is 9
// Set the enable signal for the thousands digit to 1 when the hundreds digit is 9
// Fix: Make the enable signal logic synchronous by only triggering on the positive edge of the clock
always @(posedge clk) begin
    if (reset) begin
        // Reset the enable signals
        ena_reg <= 3'd0;
    end else begin
        // Set the enable signal for the tens digit to 1 when the ones digit is 9
        ena_reg[0] = (ones_digit == 4'd9) ? 1'd1 : 1'd0;
        // Set the enable signal for the hundreds digit to 1 when the tens digit is 9
        ena_reg[1] = (tens_digit == 4'd9) ? 1'd1 : 1'd0;
        // Set the enable signal for the thousands digit to 1 when the hundreds digit is 9
        ena_reg[2] = (hundreds_digit == 4'd9) ? 1'd1 : 1'd0;
    end
end

// Step 6: Assign output signals
// Assign the output signals q and ena based on the internal registers and signals
assign q = {thousands_digit, hundreds_digit, tens_digit, ones_digit};
assign ena = ena_reg;

endmodule