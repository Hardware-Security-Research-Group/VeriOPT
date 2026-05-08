module TopModule (
    input clk,            // Clock input
    input load,           // Load control signal
    input ena,            // Enable shift control signal
    input [1:0] amount,   // Shift amount control (2 bits)
    input [63:0] data,    // 64-bit data input
    output reg [63:0] q   // 64-bit output
);

    // Step 2: Declare internal register for storing the shift register state
    reg [63:0] reg_q;

    // Step 3: Implement synchronous logic with positive edge triggered always block
    always @(posedge clk) begin
        // Step 4: Implement load functionality
        if (load) begin
            reg_q <= data;  // Load data into register
        end
        // Step 5: Implement shift functionality
        else if (ena) begin
            case (amount)
                2'b00: reg_q <= reg_q << 1;  // Shift left by 1 bit
                2'b01: reg_q <= reg_q << 8;  // Shift left by 8 bits
                2'b10: reg_q <= $signed(reg_q) >>> 1;  // Arithmetic shift right by 1 bit
                2'b11: reg_q <= $signed(reg_q) >>> 8;  // Arithmetic shift right by 8 bits
            endcase
        end
    end

    // Step 6: Assign output
    assign q = reg_q;  // Output the current value of the shift register
endmodule