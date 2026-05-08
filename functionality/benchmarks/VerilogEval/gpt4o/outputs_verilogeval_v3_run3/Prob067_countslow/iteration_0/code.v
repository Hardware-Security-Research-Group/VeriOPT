module TopModule(
    input clk,         // Clock signal
    input reset,       // Active high synchronous reset
    input slowena,     // Enable signal to pause/increment the counter
    output reg [3:0] q // 4-bit output for the counter
);

// step2: Register Declaration
// Declare a 4-bit register 'q' to store the counter value
// (Already declared in the module interface as output reg)

// step3: Always Block
// Create an always block that is sensitive to the positive edge of the clock
always @(posedge clk) begin
    // step4: Reset Logic
    // Check if the reset signal is high
    if (reset) begin
        // If reset is high, set the counter 'q' to 0
        q <= 4'd0;
    end
    else begin
        // step5: Counting Logic
        // If reset is not active, check if slowena is high
        if (slowena) begin
            // If slowena is high, increment the counter 'q'
            if (q == 4'd9) begin
                // If the counter reaches 9, reset it back to 0
                q <= 4'd0;
            end else begin
                // Otherwise, increment the counter
                q <= q + 1;
            end
        end
    end
end

// step6: Output Assignment
// The value of the register 'q' is inherently assigned to the output port 'q'
// as it is declared as an output reg in the module interface.

endmodule