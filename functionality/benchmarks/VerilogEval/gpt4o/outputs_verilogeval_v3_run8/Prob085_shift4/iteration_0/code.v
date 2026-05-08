module TopModule (
    input clk,           // Clock signal
    input areset,        // Asynchronous reset signal (positive edge triggered)
    input load,          // Load signal (synchronous)
    input ena,           // Enable signal (synchronous)
    input [3:0] data,    // 4-bit data input
    output reg [3:0] q   // 4-bit output of the shift register
);

// Internal register to hold the current state of the shift register
reg [3:0] q_reg;

// Always block triggered on the positive edge of clk or areset
always @(posedge clk or posedge areset) begin
    // Step 3: Handle asynchronous reset
    if (areset) begin
        q_reg <= 4'b0000; // Reset the shift register to zero
    end else begin
        // Step 4: Handle synchronous load and enable operations
        if (load) begin
            q_reg <= data; // Load the shift register with data
        end else if (ena) begin
            q_reg <= {1'b0, q_reg[3:1]}; // Perform right shift, q[3] becomes 0
        end
    end
end

// Step 5: Assign the internal register to the output
assign q = q_reg; // Output the current state of the shift register

endmodule