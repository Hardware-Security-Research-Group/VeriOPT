module TopModule (
    input clk,           // Clock input
    input load,          // Load control signal
    input ena,           // Enable signal for shifting
    input [1:0] amount,  // 2-bit input to choose shift amount and direction
    input [63:0] data,   // 64-bit input data
    output reg [63:0] q  // 64-bit output of the shift register
);

    // Step 2: Register Initialization
    reg [63:0] shift_reg; // 64-bit shift register to hold current value

    // Step 3: Always Block for Synchronous Operations
    always @(posedge clk) begin
        // Step 4: Load Data into Shift Register
        if (load) begin
            shift_reg <= data; // Load data into shift register
        end
        // Step 5: Shift Logic
        else if (ena) begin
            case (amount)
                2'b00: shift_reg <= shift_reg << 1;  // Shift left by 1 bit
                2'b01: shift_reg <= shift_reg << 8;  // Shift left by 8 bits
                2'b10: shift_reg <= shift_reg >>> 1; // Arithmetic shift right by 1 bit
                2'b11: shift_reg <= shift_reg >>> 8; // Arithmetic shift right by 8 bits
            endcase
        end
    end

    // Step 6: Update Output
    always @(posedge clk) begin
        q <= shift_reg; // Assign shift register value to output
    end

endmodule