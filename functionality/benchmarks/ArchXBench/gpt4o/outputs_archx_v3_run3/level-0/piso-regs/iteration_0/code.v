module piso_8bit(
    input clk,          // Clock input
    input rst,          // Synchronous reset (active high)
    input load,         // Load enable signal (active high)
    input [7:0] pin,    // Parallel input
    output reg sout     // Serial output
);

// Step 2: Register Declaration
reg [7:0] shift_reg;   // 8-bit register to hold and shift data

// Step 3: Always Block for Synchronous Operations
always @(posedge clk) begin
    // Step 4: Synchronous Reset Logic
    if (rst) begin
        shift_reg <= 8'b0; // Clear the shift register
    end
    // Step 5: Load Logic
    else if (load) begin
        shift_reg <= pin;  // Load parallel input into shift register
    end
    // Step 6: Shift Logic
    else begin
        shift_reg <= {1'b0, shift_reg[7:1]}; // Shift right by one
    end
end

// Step 7: Serial Output Assignment
always @(posedge clk) begin
    sout <= shift_reg[0]; // Assign LSB of shift_reg to sout
end

endmodule