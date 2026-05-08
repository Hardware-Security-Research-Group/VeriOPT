module TopModule (
    input clk,              // Clock signal
    input areset,           // Asynchronous reset signal
    input load,             // Load signal
    input ena,              // Enable signal
    input [3:0] data,       // 4-bit input data for loading
    output reg [3:0] q      // 4-bit output representing the shift register
);

// Step 2: Asynchronous Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset the shift register to zero when areset is asserted
        q <= 4'b0000;
    end else begin
        // Step 3: Sequential Logic for Load and Shift Operations
        if (load) begin
            // Load operation: Load data into the shift register
            q <= data;
        end else if (ena) begin
            // Shift operation: Right shift the shift register
            q <= {1'b0, q[3:1]};
        end
    end
end

// Step 5: Output Assignment
// The output 'q' is directly connected to the internal register 'q',
// and no additional assignments are needed as the register is the output.

endmodule