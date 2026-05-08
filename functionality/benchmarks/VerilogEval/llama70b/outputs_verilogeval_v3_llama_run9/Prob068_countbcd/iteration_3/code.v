// Step 1: Define the module interface
module TopModule(
    // Input ports
    input clk, 
    input reset,
    // Output ports
    output reg [2:0] ena, // 3-bit enable signal
    output reg [15:0] q   // 16-bit output signal
);

// Step 2: Define the internal signals and registers
reg [3:0] ones; // 4-bit register for ones digit
reg [3:0] tens; // 4-bit register for tens digit
reg [3:0] hundreds; // 4-bit register for hundreds digit
reg [3:0] thousands; // 4-bit register for thousands digit

// Step 3: Initialize the internal registers
always @(posedge clk) begin // Fix: Changed sensitivity to posedge clk only
    if (reset) begin // Fix: Changed reset condition to be synchronous
        // Initialize the internal registers to 0 on reset
        ones <= 4'd0;
        tens <= 4'd0;
        hundreds <= 4'd0;
        thousands <= 4'd0;
        ena <= 3'd0; // Initialize ena to 0 on reset
    end else begin
        // Step 4: Increment the ones digit
        if (ones == 4'd9) begin
            ones <= 4'd0;
            // Fix: Changed condition to only enable tens digit when ones wraps around
            if (tens < 4'd9) begin
                ena[0] <= 1'b1; // Enable tens digit increment
            end else begin
                ena[0] <= 1'b0; // Disable tens digit increment
            end
        end else begin
            ones <= ones + 1'b1;
            ena[0] <= 1'b0; // Disable tens digit increment
        end
        
        // Step 5: Increment the tens digit
        if (ena[0] && tens == 4'd9) begin
            tens <= 4'd0;
            // Fix: Changed condition to only enable hundreds digit when tens wraps around
            if (hundreds < 4'd9) begin
                ena[1] <= 1'b1; // Enable hundreds digit increment
            end else begin
                ena[1] <= 1'b0; // Disable hundreds digit increment
            end
        end else if (ena[0]) begin
            tens <= tens + 1'b1;
            ena[1] <= 1'b0; // Disable hundreds digit increment
        end else begin
            ena[1] <= 1'b0; // Disable hundreds digit increment
        end
        
        // Step 6: Increment the hundreds digit
        if (ena[1] && hundreds == 4'd9) begin
            hundreds <= 4'd0;
            // Fix: Changed condition to only enable thousands digit when hundreds wraps around
            if (thousands < 4'd9) begin
                ena[2] <= 1'b1; // Enable thousands digit increment
            end else begin
                ena[2] <= 1'b0; // Disable thousands digit increment
            end
        end else if (ena[1]) begin
            hundreds <= hundreds + 1'b1;
            ena[2] <= 1'b0; // Disable thousands digit increment
        end else begin
            ena[2] <= 1'b0; // Disable thousands digit increment
        end
        
        // Step 7: Increment the thousands digit
        if (ena[2] && thousands == 4'd9) begin
            thousands <= 4'd0;
        end else if (ena[2]) begin
            thousands <= thousands + 1'b1;
        end
    end
end

// Step 8: Assign the output signals
assign q[3:0] = ones; // Assign ones digit to output signal
assign q[7:4] = tens; // Assign tens digit to output signal
assign q[11:8] = hundreds; // Assign hundreds digit to output signal
assign q[15:12] = thousands; // Assign thousands digit to output signal

// Fix: Added a reset condition to ensure that ena is reset to 0 when reset is high
always @(posedge clk) begin
    if (reset) begin
        ena <= 3'd0;
    end
end

endmodule