module piso_8bit(
    input clk,       // Clock input
    input rst,       // Synchronous reset (active high)
    input load,      // Load enable signal (active high)
    input [7:0] pin, // Parallel input
    output sout      // Serial output
);

    // Step 2: Declare an internal 8-bit register to store the data
    reg [7:0] shift_reg;

    // Step 3, 4, 5: Always block for synchronous reset, loading, and shifting
    always @(posedge clk) begin
        if (rst) begin
            // Step 3: Implement synchronous reset to clear the shift register
            shift_reg <= 8'b0;
        end 
        else if (load) begin
            // Step 4: Load parallel data into shift register when load is active
            shift_reg <= pin;
        end 
        else begin
            // Step 5: Shift the data serially (right shift)
            shift_reg <= {1'b0, shift_reg[7:1]};
        end
    end

    // Step 6: Assign the least significant bit of shift register to serial output
    assign sout = shift_reg[0];

endmodule