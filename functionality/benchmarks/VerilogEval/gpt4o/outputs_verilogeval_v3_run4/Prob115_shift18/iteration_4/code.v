module TopModule (
    input clk,           // Clock input
    input rst_n,         // Active-low reset input
    input load,          // Load control signal
    input ena,           // Enable signal for shifting
    input [1:0] amount,  // 2-bit input to choose shift amount and direction
    input [63:0] data,   // 64-bit input data
    output reg [63:0] q  // 64-bit output of the shift register
);

    // Register Initialization
    reg [63:0] shift_reg; // 64-bit shift register to hold current value

    // Combined Always Block for Synchronous Operations and Output Update
    always @(posedge clk or negedge rst_n) begin
        // Fix: Proper reset logic to initialize the shift register
        if (!rst_n) begin
            shift_reg <= 64'b0; // Initialize shift register to zero
        end 
        // Fix: Ensure load operation takes precedence over shifting
        else if (load) begin
            shift_reg <= data; // Load data into shift register
        end 
        // Fix: Ensure shift operations are only performed when enabled
        else if (ena) begin
            case (amount)
                2'b00: shift_reg <= shift_reg << 1;  // Shift left by 1 bit
                2'b01: shift_reg <= shift_reg << 8;  // Shift left by 8 bits
                2'b10: shift_reg <= {shift_reg[63], shift_reg[63:1]}; // Arithmetic shift right by 1 bit
                2'b11: shift_reg <= {{8{shift_reg[63]}}, shift_reg[63:8]}; // Arithmetic shift right by 8 bits
            endcase
        end
        // Fix: Update output q synchronously with shift operations
        q <= shift_reg; // Update output
    end

endmodule