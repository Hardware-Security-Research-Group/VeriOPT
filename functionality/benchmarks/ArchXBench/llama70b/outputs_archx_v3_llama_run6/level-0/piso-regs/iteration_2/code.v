// Step 1: Module Declaration
module piso_8bit(
    input clk,      // Clock input
    input rst,      // Synchronous reset (active high)
    input load,     // Load enable signal (active high)
    input [7:0] pin, // Parallel input
    output reg sout  // Serial output
);

// Step 2: Register Declaration
reg [7:0] shift_reg; // 8-bit register to store the parallel input data

// Step 3: Load Logic
always @(posedge clk) begin
    // Step 5: Reset Logic
    if (rst) begin
        // Reset the register when rst is active
        shift_reg <= 8'd0;
    end else if (load) begin
        // Load the parallel input data into the register when load is active
        shift_reg <= pin;
    end else begin
        // Step 4: Shift Logic
        // Shift the data out serially on subsequent clock cycles when load is inactive
        shift_reg <= {shift_reg[6:0], 1'b0};
    end
end

// Step 6: Output Logic
// Output the serial data
always @(posedge clk) begin
    if (rst) begin
        sout <= 1'b0; // FIX: Reset sout to 0 when rst is active
    end else if (load) begin
        // FIX: Do not output anything on the load cycle
        sout <= 1'b0;
    end else begin
        // Output the most significant bit of the shift register
        sout <= shift_reg[7];
    end
end

// Step 7: Clock Edge Detection
// The clock edge detection is already handled by the posedge clk in the always block

endmodule