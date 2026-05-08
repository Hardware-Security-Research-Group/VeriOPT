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
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Initialize the internal registers to 0 on reset
        ones <= 4'd0;
        tens <= 4'd0;
        hundreds <= 4'd0;
        thousands <= 4'd0;
        // Fix: Initialize ena to 0 on reset
        ena <= 3'd0; 
    end else begin
        // Step 4: Increment the ones digit
        if (ones == 4'd9) begin
            ones <= 4'd0;
            // Fix: Enable tens digit increment
            ena[0] <= 1'b1; 
        end else begin
            ones <= ones + 1'b1;
            // Fix: Disable tens digit increment
            ena[0] <= 1'b0; 
        end
        
        // Step 5: Increment the tens digit
        if (ena[0] && tens == 4'd9) begin
            tens <= 4'd0;
            // Fix: Enable hundreds digit increment
            ena[1] <= 1'b1; 
        end else if (ena[0]) begin
            tens <= tens + 1'b1;
            // Fix: Disable hundreds digit increment
            ena[1] <= 1'b0; 
        end else begin
            // Fix: Disable hundreds digit increment
            ena[1] <= 1'b0; 
        end
        
        // Step 6: Increment the hundreds digit
        if (ena[1] && hundreds == 4'd9) begin
            hundreds <= 4'd0;
            // Fix: Enable thousands digit increment
            ena[2] <= 1'b1; 
        end else if (ena[1]) begin
            hundreds <= hundreds + 1'b1;
            // Fix: Disable thousands digit increment
            ena[2] <= 1'b0; 
        end else begin
            // Fix: Disable thousands digit increment
            ena[2] <= 1'b0; 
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

endmodule