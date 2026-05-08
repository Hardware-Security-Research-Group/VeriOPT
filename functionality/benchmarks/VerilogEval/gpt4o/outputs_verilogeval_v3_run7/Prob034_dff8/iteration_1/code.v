module TopModule (
    input clk,         // Clock input
    input [7:0] d,     // 8-bit data input
    output [7:0] q     // 8-bit data output
);

    // Step 3: Internal Registers Declaration
    // Fix: Initialize the 8-bit register to zero to avoid initial mismatches
    reg [7:0] q_reg = 8'b0;  // Initialize 8-bit register to store the state of the D flip-flops

    // Step 4: Implement D Flip-Flops
    // Always block triggered by the positive edge of the clock
    always @(posedge clk) begin
        // Assign the input 'd' to the internal register 'q_reg'
        q_reg <= d;
    end

    // Step 5: Output Assignment
    // Continuous assignment to map 'q_reg' to 'q'
    assign q = q_reg;
    
endmodule