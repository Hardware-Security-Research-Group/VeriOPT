module TopModule (
    input clk,
    input reset,
    output reg [2:0] ena, // Enable signals for tens, hundreds, and thousands digits
    output reg [15:0] q   // BCD counter output
);

// Step 2: Register Initialization
// Initialize the BCD counter and enable signals
initial begin
    q = 16'b0;
    ena = 3'b0;
end

// Step 3: Synchronous Logic with Reset
always @(posedge clk) begin
    if (reset) begin
        // Fix: Reset all digits and enable signals
        q <= 16'b0;
        ena <= 3'b0;
    end else begin
        // Step 4: BCD Counting Logic
        // Increment the ones digit
        q[3:0] <= q[3:0] + 1;
        
        // Fix: Check for carry in ones digit
        if (q[3:0] == 4'b1001) begin // Reset condition for BCD digit 9
            q[3:0] <= 4'b0000; // Reset ones digit
            q[7:4] <= q[7:4] + 1; // Increment tens digit
            ena[0] <= 1'b1; // Enable tens digit increment
        end else begin
            ena[0] <= 1'b0; // Disable tens increment
        end
        
        // Fix: Check for carry in tens digit
        if (q[7:4] == 4'b1001 && ena[0]) begin // Reset condition for BCD digit 9
            q[7:4] <= 4'b0000; // Reset tens digit
            q[11:8] <= q[11:8] + 1; // Increment hundreds digit
            ena[1] <= 1'b1; // Enable hundreds digit increment
        end else begin
            ena[1] <= 1'b0; // Disable hundreds increment
        end
        
        // Fix: Check for carry in hundreds digit
        if (q[11:8] == 4'b1001 && ena[1]) begin // Reset condition for BCD digit 9
            q[11:8] <= 4'b0000; // Reset hundreds digit
            q[15:12] <= q[15:12] + 1; // Increment thousands digit
            ena[2] <= 1'b1; // Enable thousands digit increment
        end else begin
            ena[2] <= 1'b0; // Disable thousands increment
        end
        
        // Fix: Check for carry in thousands digit
        if (q[15:12] == 4'b1001 && ena[2]) begin // Reset condition for BCD digit 9
            q[15:12] <= 4'b0000; // Reset thousands digit
        end
    end
end

endmodule